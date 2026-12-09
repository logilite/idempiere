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
 * (for example it uses a column that was removed). Those views are then listed in the error.
 */
AS
	command		VARCHAR2(200);
	invalidviews	VARCHAR2(4000);
BEGIN
	IF NOT REGEXP_LIKE(viewddl, '^\s*create\s+(or\s+replace\s+)?view\s', 'i') THEN
		RAISE_APPLICATION_ERROR(-20001, 'alterview: viewddl must be a CREATE [OR REPLACE] VIEW statement');
	END IF;

	EXECUTE IMMEDIATE viewddl;

	-- Dependent views and materialized views, directly or through another view, shallowest first
	FOR v IN (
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
		ORDER BY 3, 1
	)
	LOOP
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

	-- Report the dependent views that are still invalid
	FOR v IN (
		SELECT DISTINCT dep.Name AS viewname
		FROM (
			SELECT Name, Type
			FROM User_Dependencies
			START WITH Referenced_Name = UPPER(tablename)
				AND Referenced_Owner = USER
				AND Referenced_Type = 'VIEW'
				AND Type IN ('VIEW', 'MATERIALIZED VIEW')
			CONNECT BY NOCYCLE Referenced_Name = PRIOR Name
				AND Referenced_Owner = USER
				AND Referenced_Type IN ('VIEW', 'MATERIALIZED VIEW', 'TABLE')
				AND Type IN ('VIEW', 'MATERIALIZED VIEW')
		) dep
		WHERE EXISTS (SELECT 1 FROM User_Objects uo
			WHERE uo.Object_Name = dep.Name AND uo.Object_Type = dep.Type AND uo.Status = 'INVALID')
		ORDER BY 1
	)
	LOOP
		IF invalidviews IS NULL THEN
			invalidviews := v.viewname;
		ELSIF LENGTH(invalidviews) < 3900 THEN
			invalidviews := invalidviews || ', ' || v.viewname;
		END IF;
	END LOOP;

	IF invalidviews IS NOT NULL THEN
		RAISE_APPLICATION_ERROR(-20002, 'alterview: ' || tablename
			|| ' replaced, but these dependent views are invalid: ' || invalidviews);
	END IF;
END alterview;
/

