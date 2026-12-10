-- IDEMPIERE-7236: Adding Entity Type field on Dictionary tables which are lacking it
SELECT register_migration_script('202611301600_IDEMPIERE-7236.sql') FROM dual;


-- AD_PrintColor

-- Nov 30, 2026, 4:00:57 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217702,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',490,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','Y','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-11-30 16:00:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-11-30 16:00:56','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintColor_ID@>0','D','N','N','N','Y','62b26d89-6773-48e0-92d2-6a10118063e0','Y',0,'N','N','N','N','N','N')
;

-- Nov 30, 2026, 4:01:50 PM IST
UPDATE AD_Column SET IsMandatory='N',Updated=TO_TIMESTAMP('2026-11-30 16:01:50','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217702
;

-- Nov 30, 2026, 4:01:56 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintColor', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-11-30 16:01:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217702
;

-- Nov 30, 2026, 4:01:56 PM IST
ALTER TABLE AD_PrintColor ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;


UPDATE AD_PrintColor SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintColor_ID<1000000 OR AD_PrintColor_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Nov 30, 2026, 4:02:09 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-11-30 16:02:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217702
;

-- Nov 30, 2026, 4:02:14 PM IST
INSERT INTO t_alter_column values('ad_printcolor','EntityType','VARCHAR(40)',null,'U',null)
;

-- Nov 30, 2026, 4:02:14 PM IST
INSERT INTO t_alter_column values('ad_printcolor','EntityType',null,'NOT NULL',null,null)
;

-- Nov 30, 2026, 4:01:56 PM IST
ALTER TABLE AD_PrintColor ADD CONSTRAINT EntityType_ADPrintColor FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Nov 30, 2026, 4:18:22 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209261,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',423,217702,'Y',0,80,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-11-30 16:18:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-11-30 16:18:21','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','f43a7ad7-e406-4931-b0fb-eed04fc60f95','Y',80,1,1,1,'N','N','N','N','N')
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET SeqNo=10,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5637
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET SeqNo=20,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5639
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET SeqNo=30,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5642
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=2, ColumnSpan=1,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5643
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, XPosition=3, ColumnSpan=1,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5640
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4, ColumnSpan=2,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209261
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204557
;

-- Nov 30, 2026, 4:20:28 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-11-30 16:20:28','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5638
;

-- AD_PrintFont

-- Nov 30, 2026, 5:49:26 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217703,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',491,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-11-30 17:49:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-11-30 17:49:25','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintFont_ID@>0','D','N','N','N','Y','e5e9c965-f4ca-46ac-8dc6-daea3b1dd246','Y',0,'N','N','N','N','N','N')
;

-- Nov 30, 2026, 5:50:16 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintFont', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-11-30 17:50:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217703
;

-- Nov 30, 2026, 5:50:16 PM IST
ALTER TABLE AD_PrintFont ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintFont SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintFont_ID<1000000 OR AD_PrintFont_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;
-- Nov 30, 2026, 5:53:56 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-11-30 17:53:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217703
;

-- Nov 30, 2026, 5:53:58 PM IST
INSERT INTO t_alter_column values('ad_printfont','EntityType','VARCHAR(40)',null,'U',null)
;

-- Nov 30, 2026, 5:53:58 PM IST
INSERT INTO t_alter_column values('ad_printfont','EntityType',null,'NOT NULL',null,null)
;

-- Nov 30, 2026, 5:50:16 PM IST
ALTER TABLE AD_PrintFont ADD CONSTRAINT EntityType_ADPrintFont FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Nov 30, 2026, 5:56:41 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209262,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',424,217703,'Y',0,80,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-11-30 17:56:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-11-30 17:56:40','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','9bf7d7a7-a378-45f5-a046-17e97b3d1d58','Y',80,1,1,1,'N','N','N','N','N')
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET SeqNo=10,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5647
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET SeqNo=20,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5646
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET SeqNo=30,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5644
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET SeqNo=40, ColumnSpan=1,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5645
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, XPosition=3, ColumnSpan=1,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5650
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4, ColumnSpan=2,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209262
;

-- Nov 30, 2026, 5:57:37 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-11-30 17:57:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204558
;

-- Nov 30, 2026, 5:57:38 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-11-30 17:57:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5649
;

-- AD_PrintForm

-- Dec 2, 2026, 1:20:31 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217704,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',454,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 13:20:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:20:30','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintForm_ID@>0','D','N','N','N','Y','11e00c4e-c629-4907-9b51-3dfdfd605046','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 1:20:36 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintForm', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 13:20:36','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217704
;

-- Dec 2, 2026, 1:20:36 PM IST
ALTER TABLE AD_PrintForm ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintForm SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintForm_ID<1000000 OR AD_PrintForm_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 1:23:56 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 13:23:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217704
;

-- Dec 2, 2026, 1:23:58 PM IST
INSERT INTO t_alter_column values('ad_printform','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 1:23:58 PM IST
INSERT INTO t_alter_column values('ad_printform','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 1:20:36 PM IST
ALTER TABLE AD_PrintForm ADD CONSTRAINT EntityType_ADPrintForm FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 1:24:54 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209263,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',385,217704,'Y',0,200,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 13:24:54','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:24:54','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','16ca6ae6-ec70-48f6-a4c7-2faba8715685','Y',200,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209263
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5740
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6222
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5739
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6224
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5741
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6223
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5742
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6225
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6510
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6509
;

-- Dec 2, 2026, 1:25:19 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 13:25:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204559
;

-- AD_PrintFormat

-- Dec 2, 2026, 1:29:14 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217705,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',493,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 13:29:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:29:14','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintFormat_ID@>0','D','N','N','N','Y','0f96d5ea-4ffe-42bc-ac66-bf67dec72039','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 1:29:16 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintFormat', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 13:29:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217705
;

-- Dec 2, 2026, 1:29:16 PM IST
ALTER TABLE AD_PrintFormat ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintFormat SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintFormat_ID<1000000 OR AD_PrintFormat_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 1:30:26 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 13:30:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217705
;

-- Dec 2, 2026, 1:30:27 PM IST
INSERT INTO t_alter_column values('ad_printformat','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 1:30:27 PM IST
INSERT INTO t_alter_column values('ad_printformat','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 1:29:16 PM IST
ALTER TABLE AD_PrintFormat ADD CONSTRAINT EntityType_ADPrintFormat FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 1:35:22 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209264,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',425,217705,'Y',0,300,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 13:35:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:35:21','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','391c9ee2-c391-4728-8a60-96cc87afec8d','Y',290,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=50, XPosition=1,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209264
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5652
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8291
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5655
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5744
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5656
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5651
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5663
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5653
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205584
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5762
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6503
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5657
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=180,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5661
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=190,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5654
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=200,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5658
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=210,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=50179
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=220,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204381
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=230,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=202368
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=240,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5660
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=250,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205242
;

-- Dec 2, 2026, 1:40:38 PM IST
UPDATE AD_Field SET SeqNo=260,Updated=TO_TIMESTAMP('2026-12-02 13:40:38','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206663
;

-- AD_PrintFormatItem

-- Dec 2, 2026, 1:43:08 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217706,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',489,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 13:43:07','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:43:07','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintFormatItem_ID@>0','D','N','N','N','Y','543a57db-29cc-4a30-881d-e7b6a3e4a35b','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 1:43:11 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintFormatItem', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 13:43:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217706
;

-- Dec 2, 2026, 1:43:11 PM IST
ALTER TABLE AD_PrintFormatItem ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintFormatItem SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintFormatItem_ID<1000000 OR AD_PrintFormatItem_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 1:43:48 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 13:43:48','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217706
;

-- Dec 2, 2026, 1:43:49 PM IST
INSERT INTO t_alter_column values('ad_printformatitem','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 1:43:49 PM IST
INSERT INTO t_alter_column values('ad_printformatitem','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 1:43:11 PM IST
ALTER TABLE AD_PrintFormatItem ADD CONSTRAINT EntityType_ADPrintFormatItem FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 1:47:03 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209265,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',426,217706,'Y',0,620,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 13:47:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:47:02','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','b58398fa-f6fb-4b71-9a5e-bf84db5b40d2','Y',600,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209265
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5667
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5668
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5672
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6273
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5687
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11199
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5760
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56378
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5696
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5675
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11022
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56373
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205192
;

-- Dec 2, 2026, 1:48:16 PM IST
UPDATE AD_Field SET SeqNo=180,Updated=TO_TIMESTAMP('2026-12-02 13:48:16','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5671
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=190,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11200
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=200,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5756
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=210,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5755
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=220,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5697
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=230,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=13016
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=240,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204351
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=250,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208980
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=260,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5677
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=270,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5761
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=280,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5690
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=290,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5681
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=300,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5669
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=310,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5804
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=320,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5763
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=330,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5695
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=340,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5691
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=350,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5685
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=360,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5673
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=370,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5678
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=380,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5805
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=390,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11023
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=400,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5689
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=410,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5688
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=420,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11021
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=430,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5682
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=440,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5686
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=450, ColumnSpan=2,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206903
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=460,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204366
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=470,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=11020
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=480,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5693
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=490,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5674
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=500,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200001
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=510,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5694
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=520,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5676
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=530,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5680
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=540,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8294
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=550,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5757
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=560,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8293
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=570,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8295
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=580,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8292
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=590,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5758
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=600,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8604
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=610,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8605
;

-- Dec 2, 2026, 1:48:17 PM IST
UPDATE AD_Field SET SeqNo=620,Updated=TO_TIMESTAMP('2026-12-02 13:48:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206598
;

-- AD_PrintGraph

-- Dec 2, 2026, 1:50:22 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217707,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',521,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 13:50:21','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:50:21','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintGraph_ID@>0','D','N','N','N','Y','a28380c5-e42d-4260-9443-4c5ef84e2192','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 1:50:24 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintGraph', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 13:50:24','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217707
;

-- Dec 2, 2026, 1:50:24 PM IST
ALTER TABLE AD_PrintGraph ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintGraph SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintGraph_ID<1000000 OR AD_PrintGraph_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 1:51:37 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 13:51:37','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217707
;

-- Dec 2, 2026, 1:51:39 PM IST
INSERT INTO t_alter_column values('ad_printgraph','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 1:51:39 PM IST
INSERT INTO t_alter_column values('ad_printgraph','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 1:50:24 PM IST
ALTER TABLE AD_PrintGraph ADD CONSTRAINT EntityType_ADPrintGraph FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 1:52:36 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209266,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',434,217707,'Y',0,150,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 13:52:36','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:52:36','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','ca7711fe-3100-449c-ae43-ca50466bc0f9','Y',150,1,2,1,'N','N','N','N','N')
;

-- AD_PrintHeaderFooter

-- Dec 2, 2026, 1:55:15 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217708,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200240,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 13:55:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:55:14','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintHeaderFooter_ID@>0','D','N','N','N','Y','7ecd0142-b698-442c-8210-2398094c162b','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 1:55:17 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintHeaderFooter', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 13:55:17','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217708
;

-- Dec 2, 2026, 1:55:17 PM IST
ALTER TABLE AD_PrintHeaderFooter ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintHeaderFooter SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintHeaderFooter_ID<1000000 OR AD_PrintHeaderFooter_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 1:55:40 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 13:55:40','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217708
;

-- Dec 2, 2026, 1:55:42 PM IST
INSERT INTO t_alter_column values('ad_printheaderfooter','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 1:55:42 PM IST
INSERT INTO t_alter_column values('ad_printheaderfooter','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 1:55:17 PM IST
ALTER TABLE AD_PrintHeaderFooter ADD CONSTRAINT EntityType_ADPrintHeaderFooter FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 1:56:30 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209267,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200249,217708,'Y',0,60,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 13:56:30','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 13:56:30','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','454d58f4-fdc1-4e96-995d-dc681fd84a53','Y',60,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 1:56:47 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 13:56:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209267
;

-- Dec 2, 2026, 1:56:47 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 13:56:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205581
;

-- Dec 2, 2026, 1:56:47 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 13:56:47','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205580
;

-- AD_PrintLabel

-- Dec 2, 2026, 2:39:52 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217709,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',570,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 14:39:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:39:51','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintLabel_ID@>0','D','N','N','N','Y','b94c5af4-3023-497b-92c5-14ab0ffd180c','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 2:39:56 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintLabel', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 14:39:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217709
;

-- Dec 2, 2026, 2:39:56 PM IST
ALTER TABLE AD_PrintLabel ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintLabel SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintLabel_ID<1000000 OR AD_PrintLabel_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 2:41:54 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 14:41:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217709
;

-- Dec 2, 2026, 2:41:57 PM IST
INSERT INTO t_alter_column values('ad_printlabel','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 2:41:58 PM IST
INSERT INTO t_alter_column values('ad_printlabel','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 2:39:56 PM IST
ALTER TABLE AD_PrintLabel ADD CONSTRAINT EntityType_ADPrintLabel FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 2:43:33 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209268,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',472,217709,'Y',0,130,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 14:43:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:43:32','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','c928c5ba-782b-4bbb-a172-9143d6102e6f','Y',130,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 2:44:08 PM IST
UPDATE AD_Field SET SeqNo=10,Updated=TO_TIMESTAMP('2026-12-02 14:44:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6592
;

-- Dec 2, 2026, 2:44:08 PM IST
UPDATE AD_Field SET SeqNo=20,Updated=TO_TIMESTAMP('2026-12-02 14:44:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6584
;

-- Dec 2, 2026, 2:44:08 PM IST
UPDATE AD_Field SET SeqNo=30,Updated=TO_TIMESTAMP('2026-12-02 14:44:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6588
;

-- Dec 2, 2026, 2:44:08 PM IST
UPDATE AD_Field SET SeqNo=40,Updated=TO_TIMESTAMP('2026-12-02 14:44:08','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6586
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6587
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209268
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=80, XPosition=5,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6585
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8296
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6589
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204564
;

-- Dec 2, 2026, 2:44:09 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 14:44:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6594
;

-- AD_PrintLabelLine

-- Dec 2, 2026, 2:45:03 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217710,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',569,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 14:45:02','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:45:02','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintLabelLine_ID@>0','D','N','N','N','Y','c92473f7-1c18-4696-90a1-c6650465fba0','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 2:45:04 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintLabelLine', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 14:45:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217710
;

-- Dec 2, 2026, 2:45:04 PM IST
ALTER TABLE AD_PrintLabelLine ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintLabelLine SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintLabelLine_ID<1000000 OR AD_PrintLabelLine_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 2:45:42 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 14:45:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217710
;

-- Dec 2, 2026, 2:45:45 PM IST
INSERT INTO t_alter_column values('ad_printlabelline','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 2:45:45 PM IST
INSERT INTO t_alter_column values('ad_printlabelline','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 2:45:04 PM IST
ALTER TABLE AD_PrintLabelLine ADD CONSTRAINT EntityType_ADPrintLabelLine FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 2:47:05 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209269,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',473,217710,'Y',0,140,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 14:47:04','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:47:04','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','9d948469-a8fb-4727-87c5-fc916617c1c7','Y',140,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=10,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6595
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=20,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6601
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=30,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6602
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209269
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=5,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6598
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6596
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=90, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6597
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6607
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204565
;

-- Dec 2, 2026, 2:48:15 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 14:48:15','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6600
;

-- AD_PrintPaper

-- Dec 2, 2026, 2:49:25 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217711,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',492,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 14:49:25','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:49:25','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintPaper_ID@>0','D','N','N','N','Y','d9b7e3df-1653-4f1d-bc86-9f8916bdfa56','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 2:49:29 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintPaper', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 14:49:29','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217711
;

-- Dec 2, 2026, 2:49:29 PM IST
ALTER TABLE AD_PrintPaper ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintPaper SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintPaper_ID<1000000 OR AD_PrintPaper_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 2:50:14 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 14:50:14','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217711
;

-- Dec 2, 2026, 2:50:16 PM IST
INSERT INTO t_alter_column values('ad_printpaper','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 2:50:16 PM IST
INSERT INTO t_alter_column values('ad_printpaper','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 2:49:29 PM IST
ALTER TABLE AD_PrintPaper ADD CONSTRAINT EntityType_ADPrintPaper FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 2:50:59 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209270,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',427,217711,'Y',0,170,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 14:50:58','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 14:50:58','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','947e49ae-51d1-472f-a7ee-40df5e2db59e','Y',170,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 2:51:26 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 14:51:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209270
;

-- Dec 2, 2026, 2:51:26 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 14:51:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5706
;

-- Dec 2, 2026, 2:51:26 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=80, XPosition=5,Updated=TO_TIMESTAMP('2026-12-02 14:51:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5705
;

-- Dec 2, 2026, 2:51:26 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 14:51:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5703
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=13009
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=13010
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=13011
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5852
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5855
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5854
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5853
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5857
;

-- Dec 2, 2026, 2:51:27 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 14:51:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204567
;

-- AD_PrintTableFormat

-- Dec 2, 2026, 3:04:40 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217712,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',523,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:04:40','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:04:40','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_PrintTableFormat_ID@>0','D','N','N','N','Y','9093d4f7-a696-41d5-b9c2-0c54d7a8ae7b','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:04:43 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADPrintTableFormat', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:04:43','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217712
;

-- Dec 2, 2026, 3:04:43 PM IST
ALTER TABLE AD_PrintTableFormat ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_PrintTableFormat SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_PrintTableFormat_ID<1000000 OR AD_PrintTableFormat_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 3:05:42 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:05:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217712
;

-- Dec 2, 2026, 3:05:43 PM IST
INSERT INTO t_alter_column values('ad_printtableformat','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:05:43 PM IST
INSERT INTO t_alter_column values('ad_printtableformat','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:04:43 PM IST
ALTER TABLE AD_PrintTableFormat ADD CONSTRAINT EntityType_ADPrintTableFormat FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:06:48 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209271,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',435,217712,'Y',0,270,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:06:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:06:48','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','8321a217-1d99-47ef-9e80-bb6aa63b34d6','Y',270,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:08:30 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=70, XPosition=1,Updated=TO_TIMESTAMP('2026-12-02 15:08:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209271
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5791
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5800
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5792
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56377
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8948
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5787
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8947
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8946
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5802
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5788
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=180,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5789
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=190,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5799
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=200,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8949
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=210,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8950
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=220,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5801
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=230,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5797
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=240,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5795
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=250,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=5793
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=260, XPosition=5,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8306
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=270, XPosition=1, ColumnSpan=5,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=8300
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=280,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56335
;

-- Dec 2, 2026, 3:08:31 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 15:08:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204568
;

-- Application Dictionary 

-- AD_CtxHelp

-- Dec 2, 2026, 3:11:45 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217713,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200063,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:11:45','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:11:45','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_CtxHelp_ID@>0','D','N','N','N','Y','de5e96df-3339-42a4-a7dc-e2e3a92c52f8','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:11:49 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADCtxHelp', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:11:49','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217713
;

-- Dec 2, 2026, 3:11:49 PM IST
ALTER TABLE AD_CtxHelp ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_CtxHelp SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_CtxHelp_ID<1000000 OR AD_CtxHelp_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 3:12:39 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:12:39','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217713
;

-- Dec 2, 2026, 3:12:41 PM IST
INSERT INTO t_alter_column values('ad_ctxhelp','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:12:41 PM IST
INSERT INTO t_alter_column values('ad_ctxhelp','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:11:49 PM IST
ALTER TABLE AD_CtxHelp ADD CONSTRAINT EntityType_ADCtxHelp FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:13:50 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209272,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200074,217713,'Y',0,70,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:13:50','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:13:50','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','a4a2bc5c-5fa8-4bca-8b39-5481dc1f3bff','Y',70,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:14:04 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 15:14:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209272
;

-- Dec 2, 2026, 3:14:04 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 15:14:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=201771
;

-- Dec 2, 2026, 3:14:04 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 15:14:04','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=201773
;

-- AD_CtxHelpMsg

-- Dec 2, 2026, 3:15:23 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217714,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200064,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:15:22','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:15:22','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_CtxHelpMsg_ID@>0','D','N','N','N','Y','e57336bc-7d40-4d01-b3e5-62dc7145fb78','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:15:25 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADCtxHelpMsg', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:15:25','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217714
;

-- Dec 2, 2026, 3:15:25 PM IST
ALTER TABLE AD_CtxHelpMsg ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_CtxHelpMsg SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_CtxHelpMsg_ID<1000000 OR AD_CtxHelpMsg_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 3:15:52 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:15:52','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217714
;

-- Dec 2, 2026, 3:15:53 PM IST
INSERT INTO t_alter_column values('ad_ctxhelpmsg','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:15:53 PM IST
INSERT INTO t_alter_column values('ad_ctxhelpmsg','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:15:25 PM IST
ALTER TABLE AD_CtxHelpMsg ADD CONSTRAINT EntityType_ADCtxHelpMsg FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:16:34 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209273,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200075,217714,'Y',0,70,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:16:34','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:16:34','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','36b0f366-549d-4035-aeac-2fa0e4254142','Y',70,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:16:52 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 15:16:52','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209273
;

-- Dec 2, 2026, 3:16:52 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 15:16:52','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=201783
;

-- AD_ReportView_Col

-- Dec 2, 2026, 3:18:09 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217715,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',428,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:18:08','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:18:08','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_ReportView_Col_ID@>0','D','N','N','N','Y','d3cc9a18-acbd-46e9-a476-e65006af40cb','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:18:11 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADReportViewCol', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:18:11','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217715
;

-- Dec 2, 2026, 3:18:11 PM IST
ALTER TABLE AD_ReportView_Col ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_ReportView_Col SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_ReportView_Col_ID<1000000 OR AD_ReportView_Col_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 3:18:54 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:18:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217715
;

-- Dec 2, 2026, 3:18:56 PM IST
INSERT INTO t_alter_column values('ad_reportview_col','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:18:56 PM IST
INSERT INTO t_alter_column values('ad_reportview_col','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:18:11 PM IST
ALTER TABLE AD_ReportView_Col ADD CONSTRAINT EntityType_ADReportViewCol FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:20:31 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209274,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',354,217715,'Y',0,90,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:20:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:20:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','aba208e3-0c5f-46fd-9ffa-ab9217bb0132','Y',90,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET SeqNo=10,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=4437
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET SeqNo=20,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=4439
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET SeqNo=30,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=4441
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209274
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=5,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=4443
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204589
;

-- Dec 2, 2026, 3:20:51 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 15:20:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=4440
;

-- AD_TableAttribute

-- Dec 2, 2026, 3:32:51 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217717,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200390,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:32:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:32:51','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_TableAttribute_ID@>0','D','N','N','N','Y','b4e8b7b3-eb54-43f6-969b-20aa30d6338b','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:32:53 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADTableAttribute', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:32:53','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217717
;

-- Dec 2, 2026, 3:32:53 PM IST
ALTER TABLE AD_TableAttribute ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_TableAttribute SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_TableAttribute_ID<1000000 OR AD_TableAttribute_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;
-- Dec 2, 2026, 3:33:49 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:33:49','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217717
;

-- Dec 2, 2026, 3:33:50 PM IST
INSERT INTO t_alter_column values('ad_tableattribute','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:33:50 PM IST
INSERT INTO t_alter_column values('ad_tableattribute','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:32:53 PM IST
ALTER TABLE AD_TableAttribute ADD CONSTRAINT EntityType_ADTableAttribute FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:38:32 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209275,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200397,217717,'Y',0,120,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:38:31','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:38:31','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','8075de24-92dd-4e53-8aa0-3a88fabfff04','Y',110,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208816
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208821
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208813
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208818
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208817
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=208823
;

-- Dec 2, 2026, 3:38:59 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=110, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 15:38:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209275
;

-- Dec 2, 2026, 3:39:18 PM IST
UPDATE AD_Table SET AD_Window_ID=200157,Updated=TO_TIMESTAMP('2026-12-02 15:39:18','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=200390
;

-- AD_TableAttributeSet

-- Dec 2, 2026, 3:44:32 PM IST
UPDATE AD_Table SET AD_Window_ID=200157,Updated=TO_TIMESTAMP('2026-12-02 15:44:32','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Table_ID=200423
;

-- Dec 2, 2026, 3:44:49 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217718,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200423,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 15:44:48','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:44:48','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_TableAttributeSet_ID@>0','D','N','N','N','Y','bd053a7d-0f6b-4099-9a1b-bef0765289ea','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 3:44:51 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADTableAttributeSet', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 15:44:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217718
;

-- Dec 2, 2026, 3:44:51 PM IST
ALTER TABLE AD_TableAttributeSet ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_TableAttributeSet SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_TableAttributeSet_ID<1000000 OR AD_TableAttributeSet_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 3:45:49 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 15:45:49','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217718
;

-- Dec 2, 2026, 3:45:50 PM IST
INSERT INTO t_alter_column values('ad_tableattributeset','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 3:45:51 PM IST
INSERT INTO t_alter_column values('ad_tableattributeset','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 3:44:51 PM IST
ALTER TABLE AD_TableAttributeSet ADD CONSTRAINT EntityType_ADTableAttributeSet FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 3:50:34 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209276,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200396,217718,'Y',0,60,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 15:50:33','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 15:50:33','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','4c6ff74f-95c7-4694-8bb0-73fadf560ed9','Y',40,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 3:50:45 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 15:50:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209276
;


-- AD_AlertProcessor

-- Dec 2, 2026, 5:11:57 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217720,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',700,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:11:56','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:11:56','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_AlertProcessor_ID@>0','U','N','N','N','Y','c146a563-8bb7-492b-bf40-862c72e21f49','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:11:59 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADAlertProcessor', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:11:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217720
;

-- Dec 2, 2026, 5:11:59 PM IST
ALTER TABLE AD_AlertProcessor ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_AlertProcessor SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_AlertProcessor_ID<1000000 OR AD_AlertProcessor_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 5:13:34 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:13:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217720
;

-- Dec 2, 2026, 5:13:36 PM IST
INSERT INTO t_alter_column values('ad_alertprocessor','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:13:36 PM IST
INSERT INTO t_alter_column values('ad_alertprocessor','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:11:59 PM IST
ALTER TABLE AD_AlertProcessor ADD CONSTRAINT EntityType_ADAlertProcessor FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:15:39 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209277,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',631,217720,'Y',0,110,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:15:38','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:15:38','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','8d2dc92d-090d-4bbc-bfce-606270abc9ef','Y',120,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209277
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200506
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9530
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9532
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9524
;

-- Dec 2, 2026, 5:15:51 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 17:15:51','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9527
;

-- AD_AlertRule

-- Dec 2, 2026, 5:22:01 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217721,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',593,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:22:00','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:22:00','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_AlertRule_ID@>0','D','N','N','N','Y','bd2f66ce-c25a-41ef-9eec-5271cb75bd84','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:22:45 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADAlertRule', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:22:45','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217721
;

-- Dec 2, 2026, 5:22:45 PM IST
ALTER TABLE AD_AlertRule ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;


UPDATE AD_AlertRule SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_AlertRule_ID<1000000 OR AD_AlertRule_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 5:23:30 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:23:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217721
;

-- Dec 2, 2026, 5:23:31 PM IST
INSERT INTO t_alter_column values('ad_alertrule','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:23:31 PM IST
INSERT INTO t_alter_column values('ad_alertrule','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:23:17 PM IST
ALTER TABLE AD_AlertRule ADD CONSTRAINT EntityType_ADAlertRule FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:27:40 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209279,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',505,217721,'Y',0,150,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:27:39','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:27:39','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','5fd071d3-b883-4915-8902-e6faaada2b2e','Y',150,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209279
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6865
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6875
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=10930
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=10931
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6872
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6870
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6874
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6868
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6869
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=10932
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=6873
;

-- Dec 2, 2026, 5:27:58 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 17:27:58','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204469
;

-- AD_Attribute

-- Dec 2, 2026, 5:29:32 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217722,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',405,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:29:32','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:29:32','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_Attribute_ID@>0','D','N','N','N','Y','7ed8c5e2-e483-4bc1-a5a4-1bee011eec86','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:29:35 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADAttribute', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:29:35','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217722
;

-- Dec 2, 2026, 5:29:35 PM IST
ALTER TABLE AD_Attribute ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_Attribute SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_Attribute_ID<1000000 OR AD_Attribute_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 5:30:30 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:30:30','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217722
;

-- Dec 2, 2026, 5:30:31 PM IST
INSERT INTO t_alter_column values('ad_attribute','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:30:31 PM IST
INSERT INTO t_alter_column values('ad_attribute','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:29:35 PM IST
ALTER TABLE AD_Attribute ADD CONSTRAINT EntityType_ADAttribute FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- AD_HouseKeeping

-- Dec 2, 2026, 5:33:17 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217723,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',53147,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:33:17','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:33:17','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_HouseKeeping_ID@>0','D','N','N','N','Y','477d53d1-a7e4-40e3-9c8e-823dfd191083','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:33:19 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADHouseKeeping', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:33:19','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217723
;

-- Dec 2, 2026, 5:33:19 PM IST
ALTER TABLE AD_HouseKeeping ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_HouseKeeping SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_HouseKeeping_ID<1000000 OR AD_HouseKeeping_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 5:34:14 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:34:14','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217723
;

-- Dec 2, 2026, 5:34:15 PM IST
INSERT INTO t_alter_column values('ad_housekeeping','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:34:15 PM IST
INSERT INTO t_alter_column values('ad_housekeeping','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:33:19 PM IST
ALTER TABLE AD_HouseKeeping ADD CONSTRAINT EntityType_ADHouseKeeping FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:34:52 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209280,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',53178,217723,'Y',0,170,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:34:51','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:34:51','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','b4d5ce51-4d6b-4c1e-9528-60d93951db77','Y',170,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209280
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56362
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56357
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56356
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56368
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205834
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56367
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56365
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56358
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56354
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56364
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56361
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56360
;

-- Dec 2, 2026, 5:35:03 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 17:35:03','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=56353
;

-- AD_ImpFormat

-- Dec 2, 2026, 5:35:59 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217724,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',381,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:35:58','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:35:58','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_ImpFormat_ID@>0','D','N','N','N','Y','d5c45e95-39be-4c10-8161-3b701e323c70','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:36:00 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADImpFormat', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:36:00','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217724
;

-- Dec 2, 2026, 5:36:00 PM IST
ALTER TABLE AD_ImpFormat ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_ImpFormat SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_ImpFormat_ID<1000000 OR AD_ImpFormat_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 5:36:34 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:36:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217724
;

-- Dec 2, 2026, 5:36:35 PM IST
INSERT INTO t_alter_column values('ad_impformat','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:36:35 PM IST
INSERT INTO t_alter_column values('ad_impformat','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:36:00 PM IST
ALTER TABLE AD_ImpFormat ADD CONSTRAINT EntityType_ADImpFormat FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:37:16 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209281,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',315,217724,'Y',0,100,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:37:15','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:37:15','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','10d97d5f-51f4-47d6-bcf2-2aa0e4acc765','Y',100,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209281
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=3737
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=3720
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=58882
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=3739
;

-- Dec 2, 2026, 5:37:27 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 17:37:27','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204517
;

-- AD_ImportTemplate

-- Dec 2, 2026, 5:38:47 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217725,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200153,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:38:46','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:38:46','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_ImportTemplate_ID@>0','D','N','N','N','Y','ca8a75f7-e783-4c40-bf21-5bc7c0076b07','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:38:48 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADImportTemplate', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:38:48','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217725
;

-- Dec 2, 2026, 5:38:48 PM IST
ALTER TABLE AD_ImportTemplate ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_ImportTemplate SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_ImportTemplate_ID<1000000 OR AD_ImportTemplate_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 5:39:41 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:39:41','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217725
;

-- Dec 2, 2026, 5:39:42 PM IST
INSERT INTO t_alter_column values('ad_importtemplate','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:39:42 PM IST
INSERT INTO t_alter_column values('ad_importtemplate','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:38:48 PM IST
ALTER TABLE AD_ImportTemplate ADD CONSTRAINT EntityType_ADImportTemplate FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:40:15 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209282,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200167,217725,'Y',0,140,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:40:14','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:40:14','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','2f2671fe-b7ba-40b4-ba22-8b08dfc4b88c','Y',140,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:40:56 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:40:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209282
;

-- Dec 2, 2026, 5:40:56 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=140, XPosition=2,Updated=TO_TIMESTAMP('2026-12-02 17:40:56','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=203458
;

-- AD_Schedule

-- Dec 2, 2026, 5:42:07 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217726,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200020,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:42:07','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:42:07','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_Schedule_ID@>0','D','N','N','N','Y','ea7ce5b6-9320-41b6-9e47-2996d639d04a','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:42:09 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADSchedule', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:42:09','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217726
;

-- Dec 2, 2026, 5:42:09 PM IST
ALTER TABLE AD_Schedule ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_Schedule SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_Schedule_ID<1000000 OR AD_Schedule_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 5:42:42 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:42:42','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217726
;

-- Dec 2, 2026, 5:42:43 PM IST
INSERT INTO t_alter_column values('ad_schedule','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:42:43 PM IST
INSERT INTO t_alter_column values('ad_schedule','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:42:09 PM IST
ALTER TABLE AD_Schedule ADD CONSTRAINT EntityType_ADSchedule FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:43:17 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209283,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',200019,217726,'Y',0,130,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:43:16','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:43:16','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','83940389-d6a7-435e-ad8e-c89126d0713e','Y',130,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:43:31 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=130, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:43:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209283
;

-- Dec 2, 2026, 5:43:31 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 17:43:31','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204593
;

-- Dec 2, 2026, 5:44:24 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217727,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',688,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:44:23','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:44:23','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_Scheduler_ID@>0','D','N','N','N','Y','2c7882bf-2bc4-4bc1-a7e4-79cab4730fb4','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:44:26 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADScheduler', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:44:26','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217727
;

-- Dec 2, 2026, 5:44:26 PM IST
ALTER TABLE AD_Scheduler ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_Scheduler SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_Scheduler_ID<1000000 OR AD_Scheduler_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 5:45:01 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:45:01','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217727
;

-- Dec 2, 2026, 5:45:03 PM IST
INSERT INTO t_alter_column values('ad_scheduler','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:45:03 PM IST
INSERT INTO t_alter_column values('ad_scheduler','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:44:26 PM IST
ALTER TABLE AD_Scheduler ADD CONSTRAINT EntityType_ADScheduler FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:45:42 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209284,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',589,217727,'Y',0,160,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:45:42','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:45:42','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','927b3120-3cda-41da-86cc-fb8d1d2d685a','Y',170,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209284
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9436
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206075
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206076
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=203924
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200501
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=205355
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9432
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9442
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9443
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=9438
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=60991
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=180,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=60992
;

-- Dec 2, 2026, 5:46:07 PM IST
UPDATE AD_Field SET SeqNo=190,Updated=TO_TIMESTAMP('2026-12-02 17:46:07','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206185
;

-- AD_Sequence

-- Dec 2, 2026, 5:47:19 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217728,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',115,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:47:18','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:47:18','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_Sequence_ID@>0','D','N','N','N','Y','986ff8f2-a324-4a86-a9b1-d5fe48fe8787','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:47:20 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADSequence', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:47:20','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217728
;

-- Dec 2, 2026, 5:47:20 PM IST
ALTER TABLE AD_Sequence ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;


UPDATE AD_Sequence SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_Sequence_ID<1000000 OR AD_Sequence_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;


-- Dec 2, 2026, 5:47:53 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:47:53','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217728
;

-- Dec 2, 2026, 5:47:54 PM IST
INSERT INTO t_alter_column values('ad_sequence','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:47:54 PM IST
INSERT INTO t_alter_column values('ad_sequence','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:47:20 PM IST
ALTER TABLE AD_Sequence ADD CONSTRAINT EntityType_ADSequence FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:48:24 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209285,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',146,217728,'Y',0,210,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:48:24','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:48:24','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','d97c6e49-0d2e-44ae-a61e-028e2f3de77e','Y',210,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=60, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209285
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=330
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=331
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=635
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1554
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=110,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=329
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=120,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=54391
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=130,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=332
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=140,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=333
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=150,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200162
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=160,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200163
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=170,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=335
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=180,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=54357
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=190,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=200164
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=200,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=207132
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=210,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=1555
;

-- Dec 2, 2026, 5:48:34 PM IST
UPDATE AD_Field SET SeqNo=0,Updated=TO_TIMESTAMP('2026-12-02 17:48:34','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=204597
;

-- AD_UserQuery

-- Dec 2, 2026, 5:49:28 PM IST
INSERT INTO AD_Column (AD_Column_ID,Version,Name,Description,Help,AD_Table_ID,ColumnName,DefaultValue,FieldLength,IsKey,IsParent,IsMandatory,IsTranslated,IsIdentifier,SeqNo,IsEncrypted,AD_Reference_ID,AD_Reference_Value_ID,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,AD_Element_ID,IsUpdateable,IsSelectionColumn,ReadOnlyLogic,EntityType,IsSyncDatabase,IsAlwaysUpdateable,IsAutocomplete,IsAllowLogging,AD_Column_UU,IsAllowCopy,SeqNoSelection,IsToolbarButton,IsSecure,FKConstraintType,IsHtml,IsDisableZoomAcross,IsPartitionKey) VALUES (217729,0,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',814,'EntityType','@SQL=SELECT CASE WHEN ''@P|AdempiereSys:N@''=''Y'' THEN ''D'' ELSE get_sysconfig(''DEFAULT_ENTITYTYPE'',''U'',0,0) END FROM Dual',40,'N','N','N','N','N',0,'N',18,389,0,0,'Y',TO_TIMESTAMP('2026-12-02 17:49:28','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:49:28','YYYY-MM-DD HH24:MI:SS'),100,1682,'Y','N','@EntityType@=D & @AD_UserQuery_ID@>0','D','N','N','N','Y','ca20d440-9b58-425f-8241-f7156d697565','Y',0,'N','N','N','N','N','N')
;

-- Dec 2, 2026, 5:49:32 PM IST
UPDATE AD_Column SET FKConstraintName='EntityType_ADUserQuery', FKConstraintType='N',Updated=TO_TIMESTAMP('2026-12-02 17:49:32','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217729
;

-- Dec 2, 2026, 5:49:32 PM IST
ALTER TABLE AD_UserQuery ADD COLUMN EntityType VARCHAR(40) DEFAULT NULL 
;

UPDATE AD_UserQuery SET EntityType = CASE WHEN AD_Client_ID=0 AND (AD_UserQuery_ID<1000000 OR AD_UserQuery_ID>=2000000) THEN 'D' ELSE get_sysconfig('DEFAULT_ENTITYTYPE','U',0,0) END;

-- Dec 2, 2026, 5:49:59 PM IST
UPDATE AD_Column SET IsMandatory='Y',Updated=TO_TIMESTAMP('2026-12-02 17:49:59','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Column_ID=217729
;

-- Dec 2, 2026, 5:50:00 PM IST
INSERT INTO t_alter_column values('ad_userquery','EntityType','VARCHAR(40)',null,'U',null)
;

-- Dec 2, 2026, 5:50:00 PM IST
INSERT INTO t_alter_column values('ad_userquery','EntityType',null,'NOT NULL',null,null)
;

-- Dec 2, 2026, 5:49:32 PM IST
ALTER TABLE AD_UserQuery ADD CONSTRAINT EntityType_ADUserQuery FOREIGN KEY (EntityType) REFERENCES ad_entitytype(entitytype) DEFERRABLE INITIALLY DEFERRED
;

-- Dec 2, 2026, 5:50:45 PM IST
INSERT INTO AD_Field (AD_Field_ID,Name,Description,Help,AD_Tab_ID,AD_Column_ID,IsDisplayed,DisplayLength,SeqNo,SortNo,IsSameLine,IsHeading,IsFieldOnly,IsEncrypted,AD_Client_ID,AD_Org_ID,IsActive,Created,CreatedBy,Updated,UpdatedBy,IsReadOnly,IsCentrallyMaintained,EntityType,AD_Field_UU,IsDisplayedGrid,SeqNoGrid,XPosition,ColumnSpan,NumLines,IsQuickEntry,IsDefaultFocus,IsAdvancedField,IsQuickForm,IsDisableZoomAcross) VALUES (209286,'Entity Type','Dictionary Entity Type; Determines ownership and synchronization','The Entity Types "Dictionary", "iDempiere" and "Application" might be automatically synchronized and customizations deleted or overwritten.  

For customizations, copy the entity and select "User"!',757,217729,'Y',0,100,0,'N','N','N','N',0,0,'Y',TO_TIMESTAMP('2026-12-02 17:50:44','YYYY-MM-DD HH24:MI:SS'),100,TO_TIMESTAMP('2026-12-02 17:50:44','YYYY-MM-DD HH24:MI:SS'),100,'N','Y','D','ff1b5745-0508-4087-945c-730d92f99757','Y',100,1,2,1,'N','N','N','N','N')
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET IsDisplayed='Y', SeqNo=40, XPosition=4,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=209286
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=50,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=12244
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=60,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=12243
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=70,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=12241
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=80,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=206420
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=90,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=12246
;

-- Dec 2, 2026, 5:50:54 PM IST
UPDATE AD_Field SET SeqNo=100,Updated=TO_TIMESTAMP('2026-12-02 17:50:54','YYYY-MM-DD HH24:MI:SS'),UpdatedBy=100 WHERE AD_Field_ID=12249
;

