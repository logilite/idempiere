-- IDEMPIERE-5819 Keep dependent views when a dictionary view is recreated (alterview)
SELECT register_migration_script('202612091142_IDEMPIERE-5819.sql') FROM dual;

CREATE OR REPLACE FUNCTION alterview(tablename name, viewddl text)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
/*
 * Replace a view with a new definition, keeping the views that depend on it.
 * Called by DatabaseViewValidate (Validate View process and 2Pack import of AD_Table with
 * AD_ViewComponent), the same way t_alter_column / altercolumn is used for table columns.
 *
 * tablename  view to replace (AD_Table.TableName; resolved through search_path)
 * viewddl    complete statement that creates it: CREATE OR REPLACE VIEW <name> [(<columns>)] AS <select>
 *
 * 1. viewddl is first tried in place. PostgreSQL accepts CREATE OR REPLACE VIEW only when the
 *    new view keeps the existing columns (same names, order and types) and appends new ones.
 * 2. Otherwise (a column is removed, renamed, moved or changes type): every view and materialized
 *    view that depends on it, directly or through another view, is saved (definition, options,
 *    owner, grants, comments, column defaults, INSTEAD OF triggers, rules, indexes, populated
 *    state), dropped deepest first, the view is dropped and created from viewddl, then the
 *    dependent views are recreated shallowest first. The view's own owner, grants and comments
 *    are restored too (comments only for columns that still exist).
 *
 * All in the caller's transaction: if a dependent view cannot be recreated (for example it uses a
 * column that viewddl removed), an exception names it and everything is rolled back.
 * Objects other than views that depend on the view (a rule on a table, a function with a SQL body)
 * are not dropped: the DROP fails and the change is rolled back.
 */
declare
   command   text;
   viewoid   oid;
   viewkind  "char";
   viewtext  text[];   -- CREATE statement of each dependent view, deepest first
   viewname  text[];   -- schema-qualified name of each dependent view
   perms     text[];   -- owner and grants of each dependent view
   others    text[];   -- comments, column defaults, triggers, rules, indexes, refresh of each dependent view
   ownname   text;
   ownperms  text;
   ownothers text;
   i int;
   j int;
   v record;
   r record;
begin
   if viewddl !~* '^\s*create\s+(or\s+replace\s+)?view\s' then
      raise exception 'alterview: viewddl must be a CREATE [OR REPLACE] VIEW statement';
   end if;

   viewoid := to_regclass(tablename::text);
   if viewoid is null then
      raise notice 'executing -> %', viewddl;
      execute viewddl;
      return;
   end if;
   select relkind into viewkind from pg_class where oid = viewoid;
   if viewkind <> 'v' then
      raise exception 'alterview: % is not a view', tablename;
   end if;

   -- 1. in place
   begin
      raise notice 'executing -> %', viewddl;
      execute viewddl;
      return;
   exception
      when invalid_table_definition or duplicate_table then
         raise notice 'view % cannot be replaced in place (%), recreating it with its dependent views', tablename, sqlerrm;
   end;

   -- 2. save the view (depth 0, last) and its dependent views (deepest first)
   i := 0;
   for v in
      with recursive depv(relid, depth) as (
         select rw.ev_class, 1
            from pg_depend d join pg_rewrite rw on rw.oid = d.objid
            where d.classid = 'pg_rewrite'::regclass and d.refclassid = 'pg_class'::regclass
              and d.refobjid = viewoid and rw.ev_class <> viewoid
         union
         select rw.ev_class, depv.depth + 1
            from depv
            join pg_depend d on d.refobjid = depv.relid and d.classid = 'pg_rewrite'::regclass and d.refclassid = 'pg_class'::regclass
            join pg_rewrite rw on rw.oid = d.objid
            where rw.ev_class <> depv.relid
      )
      select depv.relid, max(depv.depth) as depth from depv group by depv.relid
      union all
      select viewoid, 0
      order by 2 desc, 1
   loop
      select c.relkind,
             format('%I.%I', ns.nspname, c.relname) as relname,
             -- the definition, with its options; a materialized view without data first
             case c.relkind
                when 'v' then format('CREATE VIEW %I.%I%s AS %s', ns.nspname, c.relname,
                                     coalesce(' WITH (' || array_to_string(c.reloptions, ', ') || ')', ''),
                                     rtrim(rtrim(pg_get_viewdef(c.oid)), ';'))
                when 'm' then format('CREATE MATERIALIZED VIEW %I.%I%s AS %s WITH NO DATA', ns.nspname, c.relname,
                                     coalesce(' WITH (' || array_to_string(c.reloptions, ', ') || ')', ''),
                                     rtrim(rtrim(pg_get_viewdef(c.oid)), ';'))
             end as viewtext,
             -- owner, when it is not the user running this, and grants
             array_to_string(array_remove(array[
                case when c.relowner <> (select oid from pg_roles where rolname = current_user) then
                   format('alter %s %I.%I owner to %I', case c.relkind when 'm' then 'materialized view' else 'view' end,
                          ns.nspname, c.relname, pg_get_userbyid(c.relowner)) end,
                (select string_agg(format('grant %s on %I.%I to %s%s', a.privilege_type, ns.nspname, c.relname,
                                          case when a.grantee = 0 then 'public' else quote_ident(pg_get_userbyid(a.grantee)) end,
                                          case when a.is_grantable then ' with grant option' else '' end), '; ')
                   from aclexplode(c.relacl) a where a.grantee <> c.relowner)
             ], null), '; ') as privs,
             -- comments, column defaults, INSTEAD OF triggers, rules, indexes, refresh (separated by chr(1))
             array_to_string(array_remove(array[
                (select format('comment on %s %I.%I is %L', case c.relkind when 'm' then 'materialized view' else 'view' end,
                               ns.nspname, c.relname, ds.description)
                   from pg_description ds where ds.objoid = c.oid and ds.classoid = 'pg_class'::regclass and ds.objsubid = 0),
                (select string_agg(format('comment on column %I.%I.%I is %L', ns.nspname, c.relname, at.attname, ds.description), chr(1))
                   from pg_description ds join pg_attribute at on at.attrelid = ds.objoid and at.attnum = ds.objsubid
                   where ds.objoid = c.oid and ds.classoid = 'pg_class'::regclass and ds.objsubid > 0),
                (select string_agg(format('alter view %I.%I alter column %I set default %s', ns.nspname, c.relname,
                                          at.attname, pg_get_expr(ad.adbin, ad.adrelid)), chr(1))
                   from pg_attrdef ad join pg_attribute at on at.attrelid = ad.adrelid and at.attnum = ad.adnum
                   where ad.adrelid = c.oid),
                (select string_agg(pg_get_triggerdef(t.oid), chr(1)) from pg_trigger t where t.tgrelid = c.oid and not t.tgisinternal),
                (select string_agg(rtrim(pg_get_ruledef(rw.oid), ';'), chr(1)) from pg_rewrite rw where rw.ev_class = c.oid and rw.rulename <> '_RETURN'),
                (select string_agg(pg_get_indexdef(ix.indexrelid), chr(1)) from pg_index ix where ix.indrelid = c.oid),
                case when c.relkind = 'm' and c.relispopulated then format('refresh materialized view %I.%I', ns.nspname, c.relname) end
             ], null), chr(1)) as others
         into r
         from pg_class c join pg_namespace ns on ns.oid = c.relnamespace
         where c.oid = v.relid;

      if v.depth = 0 then
         ownname   := r.relname;
         ownperms  := r.privs;
         ownothers := r.others;
      else
         if r.relkind not in ('v', 'm') then
            raise exception 'alterview: % (relkind %) has a rule that depends on %; change it by hand', r.relname, r.relkind, tablename;
         end if;
         raise notice 'view -> %', r.relname;
         i := i + 1;
         viewname[i] := r.relname;
         viewtext[i] := r.viewtext;
         perms[i]    := r.privs;
         others[i]   := r.others;
      end if;
   end loop;

   -- 3. drop the dependent views, deepest first, then the view
   for j in 1 .. i loop
      if viewtext[j] like 'CREATE MATERIALIZED VIEW%' then
         command := 'drop materialized view ' || viewname[j];
      else
         command := 'drop view ' || viewname[j];
      end if;
      raise notice 'executing -> %', command;
      execute command;
   end loop;
   command := 'drop view ' || ownname;
   raise notice 'executing -> %', command;
   execute command;

   -- 4. create the view, restore its owner, grants and comments
   raise notice 'executing -> %', viewddl;
   execute viewddl;
   if ownperms is not null and ownperms <> '' then
      raise notice 'executing -> %', ownperms;
      execute ownperms;
   end if;
   if ownothers is not null and ownothers <> '' then
      foreach command in array string_to_array(ownothers, chr(1)) loop
         begin
            raise notice 'executing -> %', command;
            execute command;
         exception
            when undefined_column then
               raise notice 'skipped, column no longer exists: %', command;
         end;
      end loop;
   end if;

   -- 5. recreate the dependent views, shallowest first
   for j in reverse i .. 1 loop
      begin
         raise notice 'executing -> create view %...', viewname[j];
         execute viewtext[j];
         if perms[j] is not null and perms[j] <> '' then
            raise notice 'executing -> %', perms[j];
            execute perms[j];
         end if;
         if others[j] is not null and others[j] <> '' then
            foreach command in array string_to_array(others[j], chr(1)) loop
               raise notice 'executing -> %', command;
               execute command;
            end loop;
         end if;
      exception
         when others then
            raise exception 'alterview: failed to recreate dependent view % after changing %. SQLERRM=%', viewname[j], tablename, sqlerrm;
      end;
   end loop;
end;
$function$
;

