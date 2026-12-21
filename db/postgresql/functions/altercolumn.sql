/*
 * altercolumn - change type, default and null clause of a table column, keeping dependent views
 *
 * Called through the rule alter_column_rule on t_alter_column (see the end of this file):
 * DB_PostgreSQL.getSQLModify and Convert_PostgreSQL insert a row there instead of issuing ALTER TABLE.
 *
 * Change log
 * 2026-12-21  Logilite (pack-in failure on rfsd01, see below)
 *   1. Added the six-argument variant altercolumn(..., usingclause). The rule alter_column_rule calls this
 *      variant since IDEMPIERE-3413 (migration-historic/i3.1z/postgresql/201708242015_IDEMPIERE-3413_MULTI-SELECT.sql),
 *      but this file only defined the five-argument variant, so databases kept the 2017 body of the
 *      six-argument one. That old body:
 *        - searched dependent views with "b.deptype = 'n'", which never matches a view's own _RETURN rule
 *          (its dependency on the view is deptype 'i'): views using the column were not dropped and
 *          PostgreSQL refused the ALTER ("cannot alter type of a column used by a view or rule");
 *        - did not restrict the search to the adempiere schema and did not restore grants on recreated views.
 *      The six-argument variant now holds the current logic; the five-argument variant calls it with a null
 *      using clause, so both behave the same.
 *   2. A bpchar column is compared in its short form: format_type gives 'character(1)' while the dictionary
 *      sends 'char(1)' (Yes-No columns). The two were seen as different, so every 2Pack re-delivery of a
 *      Yes-No column ran ALTER TABLE ... TYPE char(1) for nothing - and failed when a view used the column.
 *      Changed lines are marked "-- 2026-12-21".
 *   Seen on 2026-12-21 applying 2Packs to rfsd01: com.logilite.pharma.base 2Pack_11.0.574
 *   (m_product.phx_isretestdtrequired, view phx_materials_wo_retestqty_v) and com.logilite.mfg2.planning
 *   2Pack_11.1.4 (lpp_mfgplanorder.isactive, view phx_contractmfgshipment_v).
 */
CREATE OR REPLACE FUNCTION altercolumn(tablename name, columnname name, datatype name, nullclause character varying, defaultclause character varying, usingclause character varying)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
declare
   command text;
   viewtext text[];
   viewname name[];
   dropviews name[];
   perms   text[];
   privs text;
   i int;
   j int;
   v record;
   sqltype       text;
   sqltype_short text;
   typename name;
   namespace text;
begin
   namespace := 'adempiere';
   if datatype is not null then
	select pg_type.typname, format_type(pg_type.oid, pg_attribute.atttypmod)
            into typename, sqltype
            from pg_class, pg_attribute, pg_type, pg_namespace
            where relname = lower(tablename)
                and relkind in ('r','p')
                and pg_class.oid = pg_attribute.attrelid
                and attname = lower(columnname)
                and atttypid = pg_type.oid
                and pg_class.relnamespace = pg_namespace.oid
                and pg_namespace.nspname = namespace;
        sqltype_short := sqltype;
        if typename = 'numeric' then
	   sqltype_short := replace(sqltype, ',0', '');
        elsif strpos(sqltype,'character varying') = 1 then
	   sqltype_short := replace(sqltype, 'character varying', 'varchar');
        elsif typename = 'bpchar' then                               -- 2026-12-21: character(n) = char(n)
	   sqltype_short := replace(sqltype, 'character', 'char');     -- 2026-12-21
        elsif sqltype = 'timestamp without time zone' then
           sqltype_short := 'timestamp';
        end if;
        if lower(datatype) <> sqltype and lower(datatype) <> sqltype_short then
		i := 0;
		for v in
	        with recursive depv(relname, viewoid, depth) as (
		    select distinct a.relname, a.oid, 1
		        from pg_class a, pg_depend b, pg_depend c, pg_class d, pg_attribute e, pg_namespace
		        where a.oid = b.refobjid
			    and b.objid = c.objid
			    and b.refobjid <> c.refobjid
			    and c.refobjid = d.oid
			    and d.relname = lower(tablename)
			    and d.relkind in ('r','p')
			    and d.oid = e.attrelid
			    and e.attname = lower(columnname)
			    and c.refobjsubid = e.attnum
			    and a.relkind = 'v'
			    and a.relnamespace = pg_namespace.oid
			    and pg_namespace.nspname = namespace
	          union all
		    select distinct dependee.relname, dependee.oid, depv.depth+1
		        from pg_depend
			    join pg_rewrite on pg_depend.objid = pg_rewrite.oid
			    join pg_class as dependee on pg_rewrite.ev_class = dependee.oid
			    join pg_class as dependent on pg_depend.refobjid = dependent.oid
			    join pg_attribute ON pg_depend.refobjid = pg_attribute.attrelid and pg_depend.refobjsubid = pg_attribute.attnum and pg_attribute.attnum > 0
			    join depv on dependent.relname = depv.relname
	        )
	        select relname, viewoid, max(depth) from depv group by relname, viewoid order by 3 desc
		loop
		    raise notice 'view -> % %', v.relname, v.viewoid;
		    i := i + 1;
		    viewtext[i] := pg_get_viewdef(v.viewoid);
		    viewname[i] := v.relname;
		end loop;
		if i > 0 then
		   begin
		     for j in 1 .. i loop
		        SELECT String_agg('grant ' || privilege_type || ' on ' || viewname[j] || ' to "' || grantee || '"', '; ')
				into privs
				FROM information_schema.role_table_grants
				WHERE table_name=viewname[j];
			    perms[j] := privs;
		        command := 'drop view ' || viewname[j];
			    raise notice 'executing -> %', command;
		        execute command;
		        dropviews[j] := viewname[j];
		     end loop;
                     exception
                        when others then
                          i := array_upper(dropviews, 1);
                          if i > 0 then
                             for j in reverse i .. 1 loop
                                command := 'create or replace view ' || dropviews[j] || ' as ' || viewtext[j];
			        raise notice 'executing -> %', 'create or replace view ' || dropviews[j] || '...';
		                execute command;
                             end loop;
                          end if;
                          raise exception 'Failed to recreate dependent view. SQLERRM=%', SQLERRM;
                   end;
		end if;
		command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' type ' || lower(datatype);
		if usingclause is not null then                              -- 2026-12-21: from the IDEMPIERE-3413 variant
		   command := command || ' ' || usingclause;                 -- 2026-12-21
		end if;                                                      -- 2026-12-21
		raise notice 'executing -> %', command;
		execute command;
                i := array_upper(dropviews, 1);
		if i > 0 then
		   for j in reverse i .. 1 loop
		     command := 'create or replace view ' || dropviews[j] || ' as ' || viewtext[j];
		     raise notice 'executing -> %', 'create or replace view ' || dropviews[j] || '...';
		     execute command;
		     command := perms[j];
		     raise notice 'executing -> %', command;
		     execute command;
		   end loop;
		end if;
        end if;
   end if;

   if defaultclause is not null then
       if lower(defaultclause) = 'null' then
          command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' drop default ';
       else
          if defaultclause  ~ '.*[(].*[)].*' or lower(defaultclause) = 'current_timestamp' then
          	command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' set default ' || defaultclause;
          else
	  	  	command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' set default ''' || defaultclause || '''';
	  	  end if;
       end if;
       raise notice 'executing -> %', command;
       execute command;
   end if;

   if nullclause is not null then
      if lower(nullclause) = 'not null' then
          command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' set not null';
          raise notice 'executing -> %', command;
          execute command;
      elsif lower(nullclause) = 'null' then
          command := 'alter table ' || lower(tablename) || ' alter column ' || lower(columnname) || ' drop not null';
          raise notice 'executing -> %', command;
          execute command;
      end if;
   end if;
end;
$function$
;

-- 2026-12-21: the five-argument variant keeps its signature and delegates to the six-argument one
CREATE OR REPLACE FUNCTION altercolumn(tablename name, columnname name, datatype name, nullclause character varying, defaultclause character varying)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
begin
   perform altercolumn(tablename, columnname, datatype, nullclause, defaultclause, null::character varying);
end;
$function$
;

/*
create table t_alter_column
( tablename name, columnname name, datatype name, nullclause varchar(10), defaultclause varchar(200), usingclause varchar(200));

create rule alter_column_rule as on insert to t_alter_column
do instead select altercolumn(new.tablename, new.columnname, new.datatype, new.nullclause,
new.defaultclause, new.usingclause);
*/
