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
package org.adempiere.pipo2.handler;

import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.logging.Level;

import javax.xml.transform.sax.TransformerHandler;

import org.adempiere.pipo2.DataElementParameters;
import org.adempiere.pipo2.ElementHandler;
import org.adempiere.pipo2.PIPOContext;
import org.adempiere.pipo2.PackOut;
import org.adempiere.pipo2.PoExporter;
import org.compiere.model.MColumn;
import org.compiere.model.MTable;
import org.compiere.model.PO;
import org.compiere.util.Env;
import org.compiere.util.Util;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.AttributesImpl;

/**
 * Pack out handler of a dictionary table whose records reference other dictionary records
 * or have child records (IDEMPIERE-7236).<br/>
 * Import is the one of {@link GenericPOElementHandler}. Export writes, in this order:
 * <ul>
 * <li>the records referenced by the reference columns, before the record, so that import does not wait for them;</li>
 * <li>the record;</li>
 * <li>the records of the child tables, inside the record.</li>
 * </ul>
 * Referenced and child records go through their own handler when their table has one, otherwise
 * through the generic handler. A record is exported once.
 */
public abstract class ReferencingPOElementHandler extends GenericPOElementHandler {

	private static final ThreadLocal<Set<String>> ACTIVE_RECORDS = ThreadLocal.withInitial(HashSet::new);

	private final String[] referenceColumns;
	private final String[] childTables;

	/**
	 * @param tableName table of the handler, with a single &lt;TableName&gt;_ID key
	 * @param referenceColumns columns whose referenced record is exported before the record
	 * @param childTables tables whose records link to the record by &lt;TableName&gt;_ID, exported inside it
	 */
	protected ReferencingPOElementHandler(String tableName, String[] referenceColumns, String[] childTables) {
		super(tableName);
		this.referenceColumns = referenceColumns != null ? referenceColumns : new String[0];
		this.childTables = childTables != null ? childTables : new String[0];
	}

	/**
	 * @return key column of the handler table
	 */
	protected String getKeyColumn() {
		return m_tableName + "_ID";
	}

	@Override
	public void create(PIPOContext ctx, TransformerHandler document) throws SAXException {
		createRecord(ctx, document, Env.getContextAsInt(ctx.ctx, getKeyColumn()), null);
	}

	@Override
	public void packOut(PackOut packout, TransformerHandler packoutHandler, TransformerHandler docHandler, int recordId) throws Exception {
		createRecord(packout.getCtx(), packoutHandler, recordId, null);
	}

	/**
	 * Export the record with caller-provided column exclusions on the main record while
	 * keeping reference and child-table traversal using each table's own exclusions.
	 */
	void packOut(PackOut packout, TransformerHandler packoutHandler, TransformerHandler docHandler, int recordId, List<String> excludes) throws Exception {
		createRecord(packout.getCtx(), packoutHandler, recordId, excludes);
	}

	/**
	 * Export the record, the records it references before it and its child records inside it
	 * @param ctx
	 * @param document
	 * @param recordId
	 * @param excludes optional column exclusions for the main record only
	 * @throws SAXException
	 */
	private void createRecord(PIPOContext ctx, TransformerHandler document, int recordId, List<String> excludes) throws SAXException {
		if (recordId <= 0)
			return;
		String key = getKeyColumn() + "|" + recordId;
		Set<String> active = ACTIVE_RECORDS.get();
		if (!active.add(key))
			return;

		try {
			MTable table = MTable.get(ctx.ctx, m_tableName);
			PO po = table.getPO(recordId, getTrxName(ctx));
			if (po == null || po.get_ID() != recordId)
				return;
			//only records of the tenant of the pack out
			if (po.getAD_Client_ID() != Env.getAD_Client_ID(ctx.ctx))
				return;

			// Track cycle visits separately so records rejected by entity/date filters aren't marked exported
			boolean createElement = isPackOutElement(ctx, po);
			if (createElement && ctx.packOut.isExported(key))
				return;

			for (String columnName : referenceColumns) {
				int referenceId = po.get_ValueAsInt(columnName);
				MColumn column = table.getColumn(columnName);
				if (referenceId <= 0 || column == null)
					continue;
				String referenceTable = column.getReferenceTableName();
				if (Util.isEmpty(referenceTable, true))
					continue;
				createRecords(ctx, document, referenceTable, referenceTable + "_ID=" + referenceId);
			}

			if (createElement) {
				verifyPackOutRequirement(po);
				AttributesImpl atts = new AttributesImpl();
				addTypeName(atts, "table");
				document.startElement("", "", m_tableName, atts);
				PoExporter filler = new PoExporter(ctx, document, po);
				filler.export(excludes != null ? excludes : exportExcludeList(ctx, m_tableName), true);
				ctx.packOut.getCtx().ctx.put("Table_Name", m_tableName);
				try {
					new CommonTranslationHandler().packOut(ctx.packOut, document, null, po.get_ID(), po.get_UUID());
				} catch (Exception e) {
					if (log.isLoggable(Level.INFO)) log.info(e.toString());
				}
			}
			packoutTableAttibute(document, po, ctx.packOut);

			for (String childTable : childTables) {
				MTable child = MTable.get(ctx.ctx, childTable);
				StringBuilder where = new StringBuilder(getKeyColumn()).append("=").append(recordId).append(" ORDER BY ");
				if (child.getColumn("SeqNo") != null)
					where.append("SeqNo, ");
				if (child.getColumn(childTable + "_ID") != null)
					where.append(childTable).append("_ID");
				else
					where.append("Created");
				createRecords(ctx, document, childTable, where.toString());
			}

			if (createElement)
				document.endElement("", "", m_tableName);
		} finally {
			active.remove(key);
			if (active.isEmpty())
				ACTIVE_RECORDS.remove();
		}
	}

	/**
	 * Export a referenced record by table name and ID through its table handler if registered,
	 * otherwise through {@link GenericPOElementHandler}.
	 * @param ctx
	 * @param document
	 * @param tableName
	 * @param recordID
	 * @throws SAXException
	 */
	protected static void packOut(PIPOContext ctx, TransformerHandler document, String tableName, int recordID) throws SAXException {
		if (recordID <= 0)
			return;
		ElementHandler handler = ctx.packOut.getHandler(tableName);
		if (handler != null) {
			try {
				handler.packOut(ctx.packOut, document, ctx.logDocument, recordID);
			} catch (SAXException e) {
				throw e;
			} catch (Exception e) {
				throw new SAXException(e);
			}
		} else {
			createRecords(ctx, document, tableName, tableName + "_ID=" + recordID);
		}
	}

	/**
	 * Export the records of a table through the generic handler, which hands each record
	 * to the handler of its table when it has one
	 * @param ctx
	 * @param document
	 * @param tableName
	 * @param where where clause, may end with an order by
	 * @throws SAXException
	 */
	private static void createRecords(PIPOContext ctx, TransformerHandler document, String tableName, String where) throws SAXException {
		Object tableId = ctx.ctx.get(DataElementParameters.AD_TABLE_ID);
		Object sql = ctx.ctx.get(DataElementParameters.SQL_STATEMENT);
		try {
			ctx.ctx.put(DataElementParameters.AD_TABLE_ID, Integer.toString(MTable.getTable_ID(tableName)));
			ctx.ctx.put(DataElementParameters.SQL_STATEMENT, "SELECT * FROM " + tableName + " WHERE " + where);
			new GenericPOElementHandler().create(ctx, document);
		} finally {
			restore(ctx, DataElementParameters.AD_TABLE_ID, tableId);
			restore(ctx, DataElementParameters.SQL_STATEMENT, sql);
		}
	}

	private static void restore(PIPOContext ctx, String key, Object value) {
		if (value != null)
			ctx.ctx.put(key, value);
		else
			ctx.ctx.remove(key);
	}
}
