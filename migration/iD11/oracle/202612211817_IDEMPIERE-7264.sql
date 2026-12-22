-- IDEMPIERE-7264  Adding M_Product_Parent_ID on M_Product
SELECT register_migration_script('202612211817_IDEMPIERE-7264.sql') FROM dual;

SET SQLBLANKLINES ON
SET DEFINE OFF

-- 21/12/2026 18:17:39 IST
INSERT INTO AD_Element (AD_Element_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,ColumnName,Name,Description,Help,PrintName,EntityType,AD_Element_UU) VALUES (204143,0,0,'Y',TO_TIMESTAMP('2026-12-21 18:17:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-21 18:17:39','YYYY-MM-DD HH24:MI:SS'),100,'M_Product_Parent_ID','Parent Product','Summary product to which this product belongs','The Parent Product identifies the summary product under which this product is grouped as a variant. Only summary products can be selected as parent products.','Parent Product','D','3faa58de-2485-4050-9306-3f5d8e703776')
;

-- 21/12/2026 18:18:22 IST
INSERT INTO AD_Reference (AD_Reference_ID,Name,Description,ValidationType,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,EntityType,IsOrderByValue,AD_Reference_UU,ShowInactive) VALUES (200293,'M_Product Summary','Summary products available for selection as parent products','T',0,0,'Y',TO_TIMESTAMP('2026-12-21 18:18:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-21 18:18:21','YYYY-MM-DD HH24:MI:SS'),100,'D','N','3b395127-0298-4ef5-ad26-db367942e757','Y')
;

-- 21/12/2026 18:20:24 IST
INSERT INTO AD_Ref_Table (AD_Reference_ID,AD_Table_ID,AD_Key,AD_Display,WhereClause,OrderByClause,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsValueDisplayed,EntityType,AD_Ref_Table_UU,IsDisplayIdentifier) VALUES (200293,208,1402,1410,'M_Product.IsSummary=''Y''','M_Product.Value',0,0,'Y',TO_TIMESTAMP('2026-12-21 18:20:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-21 18:20:24','YYYY-MM-DD HH24:MI:SS'),100,'N','D','da668a4f-cd94-45d0-9864-4e2cd325b6f3','Y')
;

-- 21/12/2026 18:21:29 IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217739,0,'Parent Product','Summary product to which this product belongs','The Parent Product identifies the summary product under which this product is grouped as a variant. Only summary products can be selected as parent products.',208,'M_Product_Parent_ID',10,'N','N','N','N','N',0,'N',18,200293,0,0,'Y',TO_TIMESTAMP('2026-12-21 18:21:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-21 18:21:28','YYYY-MM-DD HH24:MI:SS'),100,204143,'Y','N','D','N','N','N','Y','3da1cef4-3559-497f-bf6a-711e8959ab82','N',0,'N','N','N','N','N')
;

-- 21/12/2026 18:22:01 IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,ColumnSpan,XPosition,DisplayLogic) VALUES (209297,'Parent Product','Summary product to which this product belongs','The Parent Product identifies the summary product under which this product is grouped as a variant. Only summary products can be selected as parent products.',180,217739,'Y',10,235,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-21 18:22:01','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-21 18:43:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','19448b4a-b468-4b79-aa7d-6fda25bc5887','Y',225,2,4,'@IsSummary@=N')
;

-- Dec 21, 2026, 6:54:53 PM IST
ALTER TABLE M_Product ADD M_Product_Parent_ID NUMBER(10) DEFAULT NULL
;

-- Dec 21, 2026, 6:54:53 PM IST
ALTER TABLE M_Product ADD CONSTRAINT MProductParent_MProduct FOREIGN KEY (M_Product_Parent_ID) REFERENCES m_product(m_product_id) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 22, 2026, 10:54:31 AM IST
UPDATE AD_Ref_Table SET IsValueDisplayed='Y', IsDisplayIdentifier='N',Updated=TO_TIMESTAMP('2026-12-22 10:54:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Reference_ID=200293
;


