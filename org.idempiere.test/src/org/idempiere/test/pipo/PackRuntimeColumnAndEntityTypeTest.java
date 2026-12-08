/***********************************************************************
 * This file is part of iDempiere ERP Open Source                      *
 * http://www.idempiere.org                                            *
 *                                                                     *
 * Copyright (C) Contributors                                          *
 *                                                                     *
 * This program is free software; you can redistribute it and/or       *
 * modify it under the terms of the GNU General Public License         *
 * as published by the Free Software Foundation; either version 2      *
 * of the License, or (at your option) any later version.              *
 *                                                                     *
 * This program is distributed in the hope that it will be useful,     *
 * but WITHOUT ANY WARRANTY; without even the implied warranty of      *
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the        *
 * GNU General Public License for more details.                        *
 *                                                                     *
 * You should have received a copy of the GNU General Public License   *
 * along with this program; if not, write to the Free Software         *
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston,          *
 * MA 02110-1301, USA.                                                 *
 **********************************************************************/
package org.idempiere.test.pipo;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.File;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

import org.adempiere.pipo2.DataElementParameters;
import org.adempiere.pipo2.Element;
import org.adempiere.pipo2.ElementHandler;
import org.adempiere.pipo2.IHandlerRegistry;
import org.adempiere.pipo2.OSGiHandlerRegistry;
import org.adempiere.pipo2.PIPOContext;
import org.adempiere.pipo2.PackIn;
import org.adempiere.pipo2.PackOut;
import org.adempiere.pipo2.PackoutDocument;
import org.adempiere.pipo2.PackoutItem;
import org.compiere.model.I_AD_ImpFormat;
import org.compiere.model.I_AD_PrintPaper;
import org.compiere.model.I_AD_Scheduler;
import org.compiere.model.I_AD_Sequence;
import org.compiere.model.MScheduler;
import org.compiere.model.MSequence;
import org.compiere.model.MTable;
import org.compiere.model.PO;
import org.compiere.model.Query;
import org.compiere.model.X_AD_Package_Imp;
import org.compiere.model.X_AD_Package_Imp_Detail;
import org.compiere.print.MPrintFormat;
import org.compiere.print.MPrintFormatItem;
import org.compiere.util.Env;
import org.compiere.util.Language;
import org.compiere.util.Trx;
import org.idempiere.test.AbstractTestCase;
import org.idempiere.test.DictionaryIDs;
import org.idempiere.test.LoginDetails;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestInfo;
import org.xml.sax.helpers.AttributesImpl;

/**
 * IDEMPIERE-7236: 2Pack handling of the dictionary tables that got an Entity Type column.<br/>
 * Run-time state columns (sequence counters, last / next run) are not taken over by an existing record
 * and are exported only when mandatory; print format, print format item, print paper and import format
 * records of a dictionary entity type are imported only when the dictionary is updated.
 */
public class PackRuntimeColumnAndEntityTypeTest extends AbstractTestCase {

	private static final String SYSTEM_DICTIONARY_WHERE = "AD_Client_ID=0 AND EntityType='D'";

	/** all tests run as SuperUser / System Administrator in the System tenant */
	@Override
	protected LoginDetails newLoginDetails(TestInfo testInfo) {
		return new LoginDetails(DictionaryIDs.AD_Client.SYSTEM.id, 0, DictionaryIDs.AD_User.SUPER_USER.id,
				DictionaryIDs.AD_Role.SYSTEM_ADMINISTRATOR.id, 0,
				new Timestamp(System.currentTimeMillis()), Language.getLanguage("en_US"));
	}

	@Test
	public void testExportLeavesOutOptionalRuntimeColumns() throws Exception {
		MScheduler scheduler = new MScheduler(Env.getCtx(), 0, getTrxName());
		scheduler.setName("IDEMPIERE-7236 Test Scheduler");
		scheduler.setAD_Process_ID(241); // Delete Old Notes
		scheduler.setAD_Schedule_ID(200001);
		scheduler.setSupervisor_ID(DictionaryIDs.AD_User.SUPER_USER.id);
		scheduler.setEntityType(PO.ENTITYTYPE_Dictionary);
		scheduler.setDateLastRun(Timestamp.valueOf("2026-01-01 00:00:00"));
		scheduler.setDateNextRun(Timestamp.valueOf("2026-01-02 00:00:00"));
		scheduler.setProcessing(true);
		scheduler.saveEx();
		MSequence sequence = getSystemTableSequence();

		List<PackoutItem> items = new ArrayList<PackoutItem>();
		items.add(dataItem(I_AD_Scheduler.Table_Name, I_AD_Scheduler.COLUMNNAME_AD_Scheduler_ID, scheduler.get_ID()));
		items.add(dataItem(I_AD_Sequence.Table_Name, I_AD_Sequence.COLUMNNAME_AD_Sequence_ID, sequence.get_ID()));

		Path dir = Files.createTempDirectory("packout7236");
		Path zip = Files.createTempFile("packout7236", ".zip");
		try {
			PackoutDocument doc = new PackoutDocument("Test7236", "1.0", "11", "", "", "", "", "", new Timestamp(0), new Timestamp(0));
			PackOut packOut = new PackOut();
			packOut.setCtx(Env.getCtx());
			//the records are of entity type D
			packOut.setExportDictionaryEntity(true);
			packOut.export(dir.toString() + File.separator, zip.toString(), doc, items, getTrxName());
			String xml;
			try (ZipFile zipFile = new ZipFile(zip.toFile())) {
				ZipEntry entry = zipFile.stream().filter(e -> e.getName().endsWith("dict/PackOut.xml")).findFirst().orElse(null);
				assertNotNull(entry, "PackOut.xml not in the 2Pack");
				try (InputStream in = zipFile.getInputStream(entry)) {
					xml = new String(in.readAllBytes(), StandardCharsets.UTF_8);
				}
			}

			int start = xml.indexOf("<" + I_AD_Scheduler.Table_Name + " ");
			assertTrue(start >= 0, "Scheduler not exported");
			//the scheduler element only: its process, table and print format are exported too
			String schedulerXml = xml.substring(start, xml.indexOf("</" + I_AD_Scheduler.Table_Name + ">", start));
			assertFalse(schedulerXml.contains("<" + I_AD_Scheduler.COLUMNNAME_DateLastRun), "Date Last Run exported");
			assertFalse(schedulerXml.contains("<" + I_AD_Scheduler.COLUMNNAME_DateNextRun), "Date Next Run exported");
			assertFalse(schedulerXml.contains("<" + I_AD_Scheduler.COLUMNNAME_Processing), "Processing exported");
			//mandatory, needed to create a new sequence
			assertTrue(xml.contains("<" + I_AD_Sequence.COLUMNNAME_CurrentNext + ">"), "Current Next not exported");
			assertTrue(xml.contains("<" + I_AD_Sequence.COLUMNNAME_CurrentNextSys + ">"), "Current Next System not exported");
		} finally {
			Files.deleteIfExists(zip);
			if (Files.exists(dir)) {
				try (Stream<Path> files = Files.walk(dir)) {
					files.sorted(Comparator.reverseOrder()).map(Path::toFile).forEach(File::delete);
				}
			}
		}
	}

	@Test
	public void testImportKeepsCounterOfExistingSequence() throws Exception {
		MSequence sequence = getSystemTableSequence();
		//stored values: with native sequences getCurrentNext() draws the next value
		int currentNext = sequence.get_ValueAsInt(I_AD_Sequence.COLUMNNAME_CurrentNext);
		int currentNextSys = sequence.get_ValueAsInt(I_AD_Sequence.COLUMNNAME_CurrentNextSys);

		Element element = element(I_AD_Sequence.Table_Name, sequence);
		property(element, I_AD_Sequence.COLUMNNAME_Description, "IDEMPIERE-7236 test");
		property(element, I_AD_Sequence.COLUMNNAME_CurrentNext, "1");
		property(element, I_AD_Sequence.COLUMNNAME_CurrentNextSys, "1");

		PIPOContext ctx = newPackInContext("Y");
		handler(element).startElement(ctx, element);

		sequence = new MSequence(Env.getCtx(), sequence.get_ID(), getTrxName());
		assertEquals("IDEMPIERE-7236 test", sequence.getDescription());
		assertEquals(currentNext, sequence.get_ValueAsInt(I_AD_Sequence.COLUMNNAME_CurrentNext));
		assertEquals(currentNextSys, sequence.get_ValueAsInt(I_AD_Sequence.COLUMNNAME_CurrentNextSys));
	}

	@Test
	public void testImportSkipsDictionaryPrintFormat() throws Exception {
		assertImportSkippedUnlessDictionaryUpdate(new Query(Env.getCtx(), MPrintFormat.Table_Name, SYSTEM_DICTIONARY_WHERE, getTrxName())
				.setOrderBy(MPrintFormat.COLUMNNAME_AD_PrintFormat_ID).first());
	}

	@Test
	public void testImportSkipsDictionaryPrintFormatItem() throws Exception {
		assertImportSkippedUnlessDictionaryUpdate(new Query(Env.getCtx(), MPrintFormatItem.Table_Name, SYSTEM_DICTIONARY_WHERE, getTrxName())
				.setOrderBy(MPrintFormatItem.COLUMNNAME_AD_PrintFormatItem_ID).first());
	}

	@Test
	public void testImportSkipsDictionaryPrintPaper() throws Exception {
		assertImportSkippedUnlessDictionaryUpdate(new Query(Env.getCtx(), I_AD_PrintPaper.Table_Name, SYSTEM_DICTIONARY_WHERE, getTrxName())
				.setOrderBy(I_AD_PrintPaper.COLUMNNAME_AD_PrintPaper_ID).first());
	}

	@Test
	public void testImportSkipsDictionaryImpFormat() throws Exception {
		assertImportSkippedUnlessDictionaryUpdate(new Query(Env.getCtx(), I_AD_ImpFormat.Table_Name, SYSTEM_DICTIONARY_WHERE, getTrxName())
				.setOrderBy(I_AD_ImpFormat.COLUMNNAME_AD_ImpFormat_ID).first());
	}

	/**
	 * A record of entity type D is skipped when the dictionary is not updated, and processed when it is
	 * @param po existing System record of entity type D
	 */
	private void assertImportSkippedUnlessDictionaryUpdate(PO po) throws Exception {
		assertNotNull(po, "No System record with Entity Type D");
		assertEquals("D", po.get_ValueAsString("EntityType"));

		Element element = element(po.get_TableName(), po);
		property(element, "EntityType", "D");
		handler(element).startElement(newPackInContext("N"), element);
		assertTrue(element.skip, po.get_TableName() + " of entity type D imported without dictionary update");

		element = element(po.get_TableName(), po);
		property(element, "EntityType", "D");
		handler(element).startElement(newPackInContext("Y"), element);
		assertFalse(element.skip, po.get_TableName() + " of entity type D skipped with dictionary update");
		assertFalse(element.defer, po.get_TableName() + " deferred: " + element.unresolved);
	}

	private MSequence getSystemTableSequence() {
		MSequence sequence = new Query(Env.getCtx(), I_AD_Sequence.Table_Name,
				"AD_Client_ID=0 AND IsTableID='Y' AND Name=?", getTrxName())
			.setParameters(MPrintFormat.Table_Name)
			.first();
		assertNotNull(sequence, "No table sequence for " + MPrintFormat.Table_Name);
		return sequence;
	}

	private PackoutItem dataItem(String tableName, String keyColumn, int id) {
		Map<String, Object> properties = new HashMap<String, Object>();
		properties.put(DataElementParameters.AD_TABLE_ID, MTable.getTable_ID(tableName));
		properties.put(DataElementParameters.SQL_STATEMENT, "SELECT * FROM " + tableName + " WHERE " + keyColumn + "=" + id);
		return new PackoutItem(IHandlerRegistry.TABLE_GENERIC_HANDLER, 0, properties);
	}

	/**
	 * @param tableName
	 * @param po existing record
	 * @return 2Pack element of the record, holding its UUID, tenant and organization
	 */
	private Element element(String tableName, PO po) {
		Element element = new Element("", tableName, tableName, new AttributesImpl());
		property(element, po.getUUIDColumnName(), po.get_UUID());
		property(element, "AD_Client_ID", "0");
		property(element, "AD_Org_ID", "0");
		return element;
	}

	private void property(Element element, String columnName, String value) {
		Element property = new Element("", columnName, columnName, new AttributesImpl());
		property.contents.append(value);
		property.parent = element;
		element.properties.put(columnName, property);
	}

	private ElementHandler handler(Element element) {
		ElementHandler handler = new OSGiHandlerRegistry().getHandler(element);
		assertNotNull(handler, "No handler for " + element.getElementValue());
		return handler;
	}

	/**
	 * @param updateMode Y to update the dictionary
	 * @return pack in context in the test transaction
	 */
	private PIPOContext newPackInContext(String updateMode) {
		X_AD_Package_Imp packageImp = new X_AD_Package_Imp(Env.getCtx(), 0, getTrxName());
		packageImp.setName("IDEMPIERE-7236 test");
		packageImp.saveEx();

		PIPOContext ctx = new PIPOContext();
		ctx.ctx = Env.getCtx();
		ctx.trx = Trx.get(getTrxName(), false);
		ctx.packIn = new PackIn();
		//the list of import details is created by PackIn.importXML, not used here
		try {
			Field importDetails = PackIn.class.getDeclaredField("importDetails");
			importDetails.setAccessible(true);
			importDetails.set(ctx.packIn, new ArrayList<X_AD_Package_Imp_Detail>());
		} catch (ReflectiveOperationException e) {
			throw new IllegalStateException(e);
		}
		Env.setContext(ctx.ctx, "AD_Package_Imp_ID", packageImp.getAD_Package_Imp_ID());
		Env.setContext(ctx.ctx, "UpdateMode", updateMode);
		return ctx;
	}
}
