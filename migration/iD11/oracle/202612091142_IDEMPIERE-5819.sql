-- IDEMPIERE-5819 Keep dependent views when a dictionary view is recreated (alterview)
SELECT register_migration_script('202612091142_IDEMPIERE-5819.sql') FROM dual;

SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE OR REPLACE PROCEDURE alterview
(
	tablename	IN	VARCHAR2,
	viewddl		IN	CLOB
)
/*
 * Replace a view with a new definition and revalidate the views that depend on it.
 * Called by DatabaseViewValidate (Validate View process and 2Pack import of AD_Table with
 * AD_ViewComponent); same contract as the PostgreSQL function alterview(tablename, viewddl).
 *
 * tablename  view to replace (AD_Table.TableName, in the current schema)
 * viewddl    complete statement that creates it: CREATE OR REPLACE VIEW <name> [(<columns>)] AS <select>
 *
 * Oracle does not need the dependent views to be dropped: CREATE OR REPLACE VIEW accepts any new
 * column list and keeps the grants, and the views that depend on it become INVALID. They are
 * recompiled here, shallowest first, so that an error shows now and not at the next query.
 *
 * Oracle DDL commits: the new definition stays even when a dependent view cannot be recompiled
 * (for example it uses a column that was removed). The views broken by this change are then listed
 * in the error. Dependent views that were already invalid before the change are only reported
 * with DBMS_OUTPUT, so an old broken view does not block every later change of this view.
 */
AS
	-- dependent views and materialized views, directly or through another view, shallowest first
	CURSOR depviews IS
		SELECT Name AS viewname, Type AS viewtype, MAX(Lvl) AS depth
		FROM (
			SELECT Name, Type, LEVEL AS Lvl
			FROM User_Dependencies
			START WITH Referenced_Name = UPPER(tablename)
				AND Referenced_Owner = USER
				AND Referenced_Type = 'VIEW'
				AND Type IN ('VIEW', 'MATERIALIZED VIEW')
			CONNECT BY NOCYCLE Referenced_Name = PRIOR Name
				AND Referenced_Owner = USER
				AND Referenced_Type IN ('VIEW', 'MATERIALIZED VIEW', 'TABLE')
				AND Type IN ('VIEW', 'MATERIALIZED VIEW')
		)
		GROUP BY Name, Type
		ORDER BY 3, 1;

	TYPE nameset IS TABLE OF BOOLEAN INDEX BY VARCHAR2(128);
	previnvalid	nameset;	-- dependent views invalid before the change
	command		VARCHAR2(300);
	viewstatus	VARCHAR2(7);
	invalidviews	VARCHAR2(4000);
	oldinvalid	VARCHAR2(4000);
BEGIN
	IF NOT REGEXP_LIKE(viewddl, '^\s*create\s+(or\s+replace\s+)?view\s', 'i') THEN
		RAISE_APPLICATION_ERROR(-20001, 'alterview: viewddl must be a CREATE [OR REPLACE] VIEW statement');
	END IF;

	-- 1. the dependent views that are already invalid
	FOR v IN depviews LOOP
		SELECT MAX(Status) INTO viewstatus FROM User_Objects
			WHERE Object_Name = v.viewname AND Object_Type = v.viewtype;
		IF viewstatus = 'INVALID' THEN
			previnvalid(v.viewname) := TRUE;
		END IF;
	END LOOP;

	-- 2. replace the view
	EXECUTE IMMEDIATE viewddl;

	-- 3. recompile the dependent views, shallowest first
	FOR v IN depviews LOOP
		IF v.viewtype = 'MATERIALIZED VIEW' THEN
			command := 'ALTER MATERIALIZED VIEW "' || v.viewname || '" COMPILE';
		ELSE
			command := 'ALTER VIEW "' || v.viewname || '" COMPILE';
		END IF;
		BEGIN
			EXECUTE IMMEDIATE command;
		EXCEPTION
			WHEN OTHERS THEN
				NULL;	-- reported below from User_Objects.Status
		END;
	END LOOP;

	-- 4. report the dependent views that are invalid now
	FOR v IN depviews LOOP
		SELECT MAX(Status) INTO viewstatus FROM User_Objects
			WHERE Object_Name = v.viewname AND Object_Type = v.viewtype;
		IF viewstatus = 'INVALID' THEN
			IF previnvalid.EXISTS(v.viewname) THEN
				IF oldinvalid IS NULL THEN
					oldinvalid := v.viewname;
				ELSIF LENGTH(oldinvalid) < 3900 THEN
					oldinvalid := oldinvalid || ', ' || v.viewname;
				END IF;
			ELSIF invalidviews IS NULL THEN
				invalidviews := v.viewname;
			ELSIF LENGTH(invalidviews) < 3900 THEN
				invalidviews := invalidviews || ', ' || v.viewname;
			END IF;
		END IF;
	END LOOP;

	IF oldinvalid IS NOT NULL THEN
		DBMS_OUTPUT.PUT_LINE('alterview: dependent views of ' || tablename
			|| ' that were already invalid before the change: ' || oldinvalid);
	END IF;
	IF invalidviews IS NOT NULL THEN
		RAISE_APPLICATION_ERROR(-20002, 'alterview: ' || tablename
			|| ' replaced, but these dependent views are invalid now: ' || invalidviews);
	END IF;
END alterview;
/

