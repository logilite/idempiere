-- IDEMPIERE-7264 Correct the parent product reference display settings
SELECT register_migration_script('202612221054_IDEMPIERE-7264.sql') FROM dual;

SET SQLBLANKLINES ON
SET DEFINE OFF

-- Dec 22, 2026, 10:54:31 AM IST
UPDATE AD_Ref_Table SET IsValueDisplayed='Y', IsDisplayIdentifier='N',Updated=TO_TIMESTAMP('2026-12-22 10:54:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Reference_ID=200293
;
