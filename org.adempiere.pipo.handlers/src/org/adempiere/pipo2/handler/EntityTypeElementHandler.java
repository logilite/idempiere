/******************************************************************************
 * Copyright (C) 2013 Jan Thielemann - jan.thielemann@evenos-consulting.de    *
 * This program is free software; you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY; without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program; if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 *****************************************************************************/
package org.adempiere.pipo2.handler;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.logging.Level;

import javax.xml.transform.sax.TransformerHandler;

import org.adempiere.pipo2.AbstractElementHandler;
import org.adempiere.pipo2.DataElementParameters;
import org.adempiere.pipo2.Element;
import org.adempiere.pipo2.ElementHandler;
import org.adempiere.pipo2.PIPOContext;
import org.adempiere.pipo2.PackOut;
import org.adempiere.pipo2.PackoutItem;
import org.adempiere.pipo2.PoExporter;
import org.adempiere.pipo2.PoFiller;
import org.adempiere.pipo2.exception.DatabaseAccessException;
import org.adempiere.pipo2.exception.POSaveFailedException;
import org.compiere.model.I_AD_Package_Exp_Detail;
import org.compiere.model.MTable;
import org.compiere.model.X_AD_EntityType;
import org.compiere.model.X_AD_Modification;
import org.compiere.model.X_AD_Package_Imp_Detail;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.AttributesImpl;

/**
 * @author Jan Thielemann - jan.thielemann@evenos-consulting.de
 * @author evenos Consulting GmbH - www.evenos.org
 */

public class EntityTypeElementHandler extends AbstractElementHandler{

	private ModificationElementHandler modificationHandler = new ModificationElementHandler();
	
	private List<Integer> entityTypes = new ArrayList<Integer>();

	/**
	 * Dictionary tables exported first, in this order, from the highest to the lowest level element.
	 * The handler of a higher level element exports the elements it depends on and its children
	 * inside it and an element is never exported twice, so the original pack out structure
	 * (Menu, Window, Tab, Field, ...) is kept. Other tables with an entity type follow.<br/>
	 * Tables without a handler that exports what they reference come after the tables they reference:
	 * context help and the print building blocks (color, font, paper, table format, header / footer)
	 * before the elements using them, print formats after the processes, windows and report views
	 * they reference, schedules before alert processors and schedulers (IDEMPIERE-7236).
	 */
	private static final List<String> DICTIONARY_TABLE_ORDER = Arrays.asList(
			"AD_CtxHelp", "AD_CtxHelpMsg",
			"AD_PrintColor", "AD_PrintFont", "AD_PrintPaper", "AD_PrintTableFormat", "AD_PrintHeaderFooter",
			"AD_Menu", "AD_Window", "AD_Tab","AD_Table","AD_Reference", "AD_Ref_List", "AD_Ref_Table", "AD_Val_Rule", "AD_Element", "AD_Column", "AD_Field", "AD_FieldGroup", "AD_ToolBarButton",
			"AD_InfoWindow", "AD_InfoColumn", "AD_InfoProcess", "AD_InfoRelated",
			"AD_TableIndex", "AD_IndexColumn", "AD_ViewComponent", "AD_ViewColumn",
			"AD_Process", "AD_Process_Para", "AD_ReportView",
			"AD_PrintFormat", "AD_PrintFormatItem", "AD_PrintGraph",
			"AD_Form", "AD_Task",
			"AD_Workflow", "AD_WF_Node", "AD_WF_NodeNext", "AD_WF_NextCondition", "AD_WF_Node_Para",
			"AD_WF_Node_Var", "AD_WF_Responsible",
			"AD_Message", "AD_SysConfig", "AD_Rule", "AD_ModelValidator",
			"AD_Schedule");
	
	@Override
	public void startElement(PIPOContext ctx, Element element)
			throws SAXException {
		List<String> excludes = defaultExcludeList(X_AD_EntityType.Table_Name);
		
		String entitytype = getStringValue(element, "EntityType");
		String action = null;
		if (isProcessElement(ctx.ctx, entitytype)) {
			X_AD_EntityType m_EntityType = findPO(ctx, element);
			
			if (m_EntityType == null) {
				m_EntityType = new X_AD_EntityType(ctx.ctx, 0, getTrxName(ctx));
			}
			
			if (entityTypes.contains(m_EntityType.getAD_EntityType_ID())) {
				element.skip = true;
				return;
			}

			PoFiller pf = new PoFiller(ctx, m_EntityType, element, this);
			List<String> notfounds = pf.autoFill(excludes);
			if (notfounds.size() > 0) {
				element.defer = true;
				element.unresolved = notfounds.toString();
				return;
			}
			
			if (m_EntityType.is_new() || m_EntityType.is_Changed()) {
				X_AD_Package_Imp_Detail impDetail = createImportDetail(ctx, element.qName, X_AD_EntityType.Table_Name, X_AD_EntityType.Table_ID);
				if (!m_EntityType.is_new()) {				
					backupRecord(ctx, impDetail.getAD_Package_Imp_Detail_ID(), X_AD_EntityType.Table_Name, m_EntityType);
					action = "Update";
				} else {
					action = "New";
				}
	
				if (m_EntityType.save(getTrxName(ctx)) == true) {
					logImportDetail(ctx, impDetail, 1, m_EntityType.getName(),
							m_EntityType.get_ID(), action);
	
					element.recordId = m_EntityType.getAD_EntityType_ID();
	
					entityTypes.add(m_EntityType.getAD_EntityType_ID());
	
				} else {
					logImportDetail(ctx, impDetail, 0, m_EntityType.getName(),
							m_EntityType.get_ID(), action);
					throw new POSaveFailedException("Failed to save Entity Type " + m_EntityType.getName());
				}
			}
			
		}else {
			element.skip = true;
		}
	}

	@Override
	public void endElement(PIPOContext ctx, Element element)
			throws SAXException {
	}

	public void create(PIPOContext ctx, TransformerHandler document) throws SAXException {
		int AD_ElementType_ID = Env.getContextAsInt(ctx.ctx, X_AD_EntityType.COLUMNNAME_AD_EntityType_ID);
		if (ctx.packOut.isExported(X_AD_EntityType.COLUMNNAME_AD_EntityType_ID+"|"+AD_ElementType_ID))
			return;

		PackOut packOut = ctx.packOut;
		
		boolean createElement = true;
		X_AD_EntityType m_EntityType = new X_AD_EntityType(ctx.ctx, AD_ElementType_ID, null);
		if(ctx.packOut.getFromDate() != null){
			if(m_EntityType.getUpdated().compareTo(ctx.packOut.getFromDate()) < 0){
				createElement = false;
			}
		}
		
		if(createElement){
			verifyPackOutRequirement(m_EntityType);
			AttributesImpl atts = new AttributesImpl();
			addTypeName(atts, "table");
			document.startElement("", "", X_AD_EntityType.Table_Name, atts);
			createEntityTypeBinding(ctx, document, m_EntityType);
		}
		
		String sql = "SELECT AD_Modification_ID FROM AD_Modification WHERE entitytype = ?";
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			pstmt = DB.prepareStatement(sql, getTrxName(ctx));
			pstmt.setString(1, m_EntityType.getEntityType());
			rs = pstmt.executeQuery();
			while (rs.next()) {
				ElementHandler handler = packOut.getHandler("AD_Modification");
				handler.packOut(packOut,document,null,rs.getInt("AD_Modification_ID"));

				createModificaiton(ctx, document, rs.getInt("AD_Modification_ID"));
			}
		} catch (Exception e) {
			log.log(Level.SEVERE, e.getLocalizedMessage(), e);
			if (e instanceof SAXException)
				throw (SAXException) e;
			else if (e instanceof SQLException)
				throw new DatabaseAccessException("Failed to export EntityType.", e);
			else if (e instanceof RuntimeException)
				throw (RuntimeException) e;
			else
				throw new RuntimeException("Failed to export EntityType.", e);
		} finally {
			DB.close(rs, pstmt);
		}
		
		
		if (createElement) {
			document.endElement("", "", X_AD_EntityType.Table_Name);
		}

		if (isExportFullEntityChange(packOut))
			createDictionaryElements(ctx, document, m_EntityType.getEntityType());
	}

	/**
	 * @param packOut
	 * @return true if the current pack out line is an entity type line with Export Full Entity Change ticked
	 */
	private boolean isExportFullEntityChange(PackOut packOut) {
		PackoutItem item = packOut.getCurrentPackoutItem();
		return item != null && X_AD_EntityType.Table_Name.equals(item.getType())
				&& Boolean.TRUE.equals(item.getProperty(I_AD_Package_Exp_Detail.COLUMNNAME_IsExportFullEntityChange));
	}

	/**
	 * Export all application dictionary records of the entity type, when Export Full Entity Change
	 * is ticked on the pack out line (IDEMPIERE-7144).<br/>
	 * Only records of this entity type are exported, records updated before From Date of the pack out are skipped.
	 * @param ctx
	 * @param document
	 * @param entityType
	 * @throws SAXException
	 */
	private void createDictionaryElements(PIPOContext ctx, TransformerHandler document, String entityType) throws SAXException {
		PackOut packOut = ctx.packOut;
		Set<String> entityTypeFilter = new HashSet<String>(packOut.getEntityTypes());
		//entity type is not part of the pack out
		if (!entityTypeFilter.isEmpty() && !entityTypeFilter.contains(entityType))
			return;

		GenericPOElementHandler genericHandler = new GenericPOElementHandler();
		try {
			//don't export records of other entity type referenced by a record of this entity type
			packOut.setEntityTypes(entityType);
			for (String tableName : getDictionaryTableNames(ctx)) {
				StringBuilder sql = new StringBuilder("SELECT * FROM ").append(tableName)
						.append(" WHERE EntityType=").append(DB.TO_STRING(entityType));
				if (packOut.getFromDate() != null)
					sql.append(" AND Updated>=").append(DB.TO_DATE(packOut.getFromDate(), false));
				sql.append(" ORDER BY Created, ").append(tableName).append("_ID");
				ctx.ctx.put(DataElementParameters.AD_TABLE_ID, Integer.toString(MTable.getTable_ID(tableName)));
				ctx.ctx.put(DataElementParameters.SQL_STATEMENT, sql.toString());
				try {
					genericHandler.create(ctx, document);
				} finally {
					ctx.ctx.remove(DataElementParameters.AD_TABLE_ID);
					ctx.ctx.remove(DataElementParameters.SQL_STATEMENT);
				}
			}
		} finally {
			packOut.getEntityTypes().clear();
			packOut.getEntityTypes().addAll(entityTypeFilter);
		}
	}

	/**
	 * Get the application dictionary tables that have an entity type and a single ID key.
	 * @param ctx
	 * @return table names, in the order to export
	 */
	private List<String> getDictionaryTableNames(PIPOContext ctx) {
		//system level tables only, never transaction data
		final String sql = "SELECT t.TableName FROM AD_Table t "
				+ "WHERE t.IsActive='Y' AND t.IsView='N' AND t.AccessLevel IN ('4','6','7') "
				+ "AND t.TableName NOT IN ('AD_EntityType','AD_Modification') "
				+ "AND EXISTS (SELECT 1 FROM AD_Column c WHERE c.AD_Table_ID=t.AD_Table_ID AND c.IsActive='Y' AND c.ColumnName='EntityType') "
				+ "AND EXISTS (SELECT 1 FROM AD_Column c WHERE c.AD_Table_ID=t.AD_Table_ID AND c.IsActive='Y' AND c.ColumnName=t.TableName||'_ID') "
				+ "ORDER BY t.TableName";
		List<String> found = new ArrayList<String>();
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			pstmt = DB.prepareStatement(sql, getTrxName(ctx));
			rs = pstmt.executeQuery();
			while (rs.next())
				found.add(rs.getString(1));
		} catch (SQLException e) {
			throw new DatabaseAccessException("Failed to export EntityType.", e);
		} finally {
			DB.close(rs, pstmt);
		}

		List<String> tableNames = new ArrayList<String>();
		for (String tableName : DICTIONARY_TABLE_ORDER) {
			if (found.remove(tableName))
				tableNames.add(tableName);
		}
		tableNames.addAll(found);
		return tableNames;
	}
	
	private void createModificaiton(PIPOContext ctx, TransformerHandler document,
			int AD_Modification_ID) throws SAXException {
		Env.setContext(ctx.ctx, X_AD_Modification.COLUMNNAME_AD_Modification_ID, AD_Modification_ID);
		modificationHandler.create(ctx, document);
		ctx.ctx.remove(X_AD_Modification.COLUMNNAME_AD_Modification_ID);
	}
	
	private void createEntityTypeBinding(PIPOContext ctx, TransformerHandler document,
			X_AD_EntityType m_EntityType) {
		PoExporter filler = new PoExporter(ctx, document, m_EntityType);
		List<String> excludes = defaultExcludeList(X_AD_EntityType.Table_Name);

		if (m_EntityType.getAD_EntityType_ID() <= PackOut.MAX_OFFICIAL_ID)
			filler.add(X_AD_EntityType.COLUMNNAME_AD_EntityType_ID, new AttributesImpl());

		filler.export(excludes);
	}
	
	@Override
	public void packOut(PackOut packout, TransformerHandler packoutHandler,
			TransformerHandler docHandler, int recordId) throws Exception {
		Env.setContext(packout.getCtx().ctx, X_AD_EntityType.COLUMNNAME_AD_EntityType_ID, recordId);
		this.create(packout.getCtx(), packoutHandler);
		packout.getCtx().ctx.remove(X_AD_EntityType.COLUMNNAME_AD_EntityType_ID);
	}

}
