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
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.File;
import java.io.InputStream;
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
import org.adempiere.pipo2.IHandlerRegistry;
import org.adempiere.pipo2.PackOut;
import org.adempiere.pipo2.PackoutDocument;
import org.adempiere.pipo2.PackoutItem;
import org.compiere.model.I_AD_PrintColor;
import org.compiere.model.I_AD_PrintFont;
import org.compiere.model.I_AD_PrintTableFormat;
import org.compiere.model.I_AD_Process;
import org.compiere.model.I_AD_Schedule;
import org.compiere.model.I_AD_Scheduler;
import org.compiere.model.I_AD_Scheduler_Para;
import org.compiere.model.MTable;
import org.compiere.model.PO;
import org.compiere.model.Query;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.compiere.util.Language;
import org.idempiere.test.AbstractTestCase;
import org.idempiere.test.DictionaryIDs;
import org.idempiere.test.LoginDetails;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestInfo;

/**
 * IDEMPIERE-7236: pack out handlers of dictionary tables that reference other records or have
 * child records export the referenced records first, once, and the child records inside the record.
 */
public class PackReferencingHandlerTest extends AbstractTestCase {

	/** all tests run as SuperUser / System Administrator in the System tenant */
	@Override
	protected LoginDetails newLoginDetails(TestInfo testInfo) {
		return new LoginDetails(DictionaryIDs.AD_Client.SYSTEM.id, 0, DictionaryIDs.AD_User.SUPER_USER.id,
				DictionaryIDs.AD_Role.SYSTEM_ADMINISTRATOR.id, 0,
				new Timestamp(System.currentTimeMillis()), Language.getLanguage("en_US"));
	}

	@Test
	public void testPrintTableFormatExportsFontsAndColorsFirst() throws Exception {
		PO tableFormat = new Query(Env.getCtx(), I_AD_PrintTableFormat.Table_Name,
				"AD_Client_ID=0 AND Hdr_PrintFont_ID IS NOT NULL AND Line_PrintColor_ID IS NOT NULL", getTrxName())
			.setOrderBy(I_AD_PrintTableFormat.COLUMNNAME_AD_PrintTableFormat_ID).first();
		assertNotNull(tableFormat, "No System print table format with header font and line color");

		//the record twice: it and what it references are exported once
		String xml = export(dataItem(I_AD_PrintTableFormat.Table_Name, I_AD_PrintTableFormat.COLUMNNAME_AD_PrintTableFormat_ID, tableFormat.get_ID()),
				dataItem(I_AD_PrintTableFormat.Table_Name, I_AD_PrintTableFormat.COLUMNNAME_AD_PrintTableFormat_ID, tableFormat.get_ID()));

		int start = recordIndex(xml, I_AD_PrintTableFormat.Table_Name, tableFormat.get_UUID());
		assertReferencedFirst(xml, start, I_AD_PrintFont.Table_Name, tableFormat.get_ValueAsInt(I_AD_PrintTableFormat.COLUMNNAME_Hdr_PrintFont_ID));
		assertReferencedFirst(xml, start, I_AD_PrintColor.Table_Name, tableFormat.get_ValueAsInt(I_AD_PrintTableFormat.COLUMNNAME_Line_PrintColor_ID));
	}

	@Test
	public void testSchedulerExportsReferencesFirstAndParametersInside() throws Exception {
		PO scheduler = new Query(Env.getCtx(), I_AD_Scheduler.Table_Name,
				"AD_Client_ID=0 AND EXISTS (SELECT 1 FROM AD_Scheduler_Para p WHERE p.AD_Scheduler_ID=AD_Scheduler.AD_Scheduler_ID)", getTrxName())
			.setOrderBy(I_AD_Scheduler.COLUMNNAME_AD_Scheduler_ID).first();
		assertNotNull(scheduler, "No System scheduler with parameters");

		String xml = export(dataItem(I_AD_Scheduler.Table_Name, I_AD_Scheduler.COLUMNNAME_AD_Scheduler_ID, scheduler.get_ID()));

		int start = recordIndex(xml, I_AD_Scheduler.Table_Name, scheduler.get_UUID());
		assertReferencedFirst(xml, start, I_AD_Schedule.Table_Name, scheduler.get_ValueAsInt(I_AD_Scheduler.COLUMNNAME_AD_Schedule_ID));
		assertReferencedFirst(xml, start, I_AD_Process.Table_Name, scheduler.get_ValueAsInt(I_AD_Scheduler.COLUMNNAME_AD_Process_ID));

		int end = xml.indexOf("</" + I_AD_Scheduler.Table_Name + ">", start);
		assertTrue(end > start);
		String schedulerXml = xml.substring(start, end);
		List<PO> parameters = new Query(Env.getCtx(), I_AD_Scheduler_Para.Table_Name,
				I_AD_Scheduler_Para.COLUMNNAME_AD_Scheduler_ID + "=?", getTrxName())
			.setParameters(scheduler.get_ID()).list();
		assertTrue(parameters.size() > 0);
		for (PO parameter : parameters) {
			String uuid = parameter.get_UUID();
			assertTrue(schedulerXml.contains(uuElement(I_AD_Scheduler_Para.Table_Name, uuid)), "Scheduler parameter " + uuid + " not inside the scheduler");
			assertEquals(1, count(xml, uuElement(I_AD_Scheduler_Para.Table_Name, uuid)), "Scheduler parameter " + uuid + " not exported once");
		}
	}

	/**
	 * The referenced record is exported once, before the referencing record
	 * @param xml
	 * @param start position of the referencing record
	 * @param tableName table of the referenced record
	 * @param id id of the referenced record
	 */
	private void assertReferencedFirst(String xml, int start, String tableName, int id) {
		assertTrue(id > 0, tableName + " not referenced");
		String uuid = DB.getSQLValueStringEx(getTrxName(), "SELECT " + PO.getUUIDColumnName(tableName) + " FROM " + tableName
				+ " WHERE " + tableName + "_ID=?", id);
		String element = uuElement(tableName, uuid);
		int index = xml.indexOf(element);
		assertTrue(index >= 0, tableName + " " + uuid + " not exported");
		assertTrue(index < start, tableName + " " + uuid + " exported after the record referencing it");
		assertEquals(1, count(xml, element), tableName + " " + uuid + " not exported once");
	}

	/**
	 * @return position of the start tag of the record
	 */
	private int recordIndex(String xml, String tableName, String uuid) {
		int index = xml.indexOf(uuElement(tableName, uuid));
		assertTrue(index >= 0, tableName + " " + uuid + " not exported");
		assertEquals(1, count(xml, uuElement(tableName, uuid)), tableName + " " + uuid + " not exported once");
		return xml.lastIndexOf("<" + tableName + " ", index);
	}

	private String uuElement(String tableName, String uuid) {
		String column = PO.getUUIDColumnName(tableName);
		return "<" + column + ">" + uuid + "</" + column + ">";
	}

	private int count(String xml, String text) {
		int count = 0;
		for (int index = xml.indexOf(text); index >= 0; index = xml.indexOf(text, index + 1))
			count++;
		return count;
	}

	private PackoutItem dataItem(String tableName, String keyColumn, int id) {
		Map<String, Object> properties = new HashMap<String, Object>();
		properties.put(DataElementParameters.AD_TABLE_ID, MTable.getTable_ID(tableName));
		properties.put(DataElementParameters.SQL_STATEMENT, "SELECT * FROM " + tableName + " WHERE " + keyColumn + "=" + id);
		return new PackoutItem(IHandlerRegistry.TABLE_GENERIC_HANDLER, 0, properties);
	}

	/**
	 * Pack out the items, records of entity type D included
	 * @return content of PackOut.xml
	 */
	private String export(PackoutItem... packoutItems) throws Exception {
		List<PackoutItem> items = new ArrayList<PackoutItem>(List.of(packoutItems));
		Path dir = Files.createTempDirectory("packout7236");
		Path zip = Files.createTempFile("packout7236", ".zip");
		try {
			PackoutDocument doc = new PackoutDocument("Test7236", "1.0", "11", "", "", "", "", "", new Timestamp(0), new Timestamp(0));
			PackOut packOut = new PackOut();
			packOut.setCtx(Env.getCtx());
			packOut.setExportDictionaryEntity(true);
			packOut.export(dir.toString() + File.separator, zip.toString(), doc, items, getTrxName());
			try (ZipFile zipFile = new ZipFile(zip.toFile())) {
				ZipEntry entry = zipFile.stream().filter(e -> e.getName().endsWith("dict/PackOut.xml")).findFirst().orElse(null);
				assertNotNull(entry, "PackOut.xml not in the 2Pack");
				try (InputStream in = zipFile.getInputStream(entry)) {
					return new String(in.readAllBytes(), StandardCharsets.UTF_8);
				}
			}
		} finally {
			Files.deleteIfExists(zip);
			if (Files.exists(dir)) {
				try (Stream<Path> files = Files.walk(dir)) {
					files.sorted(Comparator.reverseOrder()).map(Path::toFile).forEach(File::delete);
				}
			}
		}
	}
}
