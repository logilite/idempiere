/******************************************************************************
 * Product: Compiere ERP & CRM Smart Business Solution                        *
 * Copyright (C) 1999-2007 ComPiere, Inc. All Rights Reserved.                *
 * This program is free software, you can redistribute it and/or modify it    *
 * under the terms version 2 of the GNU General Public License as published   *
 * by the Free Software Foundation. This program is distributed in the hope   *
 * that it will be useful, but WITHOUT ANY WARRANTY, without even the implied *
 * warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.           *
 * See the GNU General Public License for more details.                       *
 * You should have received a copy of the GNU General Public License along    *
 * with this program, if not, write to the Free Software Foundation, Inc.,    *
 * 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA.                     *
 * For the text or an alternative of this public license, you may reach us    *
 * ComPiere, Inc., 3600 Bridge Parkway #102, Redwood City, CA 94065, USA      *
 * or via info@compiere.org or http://www.compiere.org/license.html           *
 *****************************************************************************/
package org.compiere.process;

import java.sql.CallableStatement;
import java.sql.Clob;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.Properties;

import org.adempiere.exceptions.AdempiereException;
import org.compiere.db.Database;
import org.compiere.dbPort.Convert;
import org.compiere.model.MTable;
import org.compiere.model.MViewColumn;
import org.compiere.model.MViewComponent;
import org.compiere.util.DB;
import org.compiere.util.Msg;
import org.compiere.util.Trx;

/**
 * Process to create or update DB view with view definition from AD_ViewComponent
 */
@org.adempiere.base.annotation.Process
public class DatabaseViewValidate extends SvrProcess {

	private int		p_AD_Table_ID = 0;

	@Override
	protected void prepare()
	{
		p_AD_Table_ID = getRecord_ID();
	}

	@Override
	protected String doIt() throws Exception
	{
		MTable table = new MTable(getCtx(), p_AD_Table_ID, get_TrxName());
		log.info(table.toString());
		if (!table.isView() || !table.isActive())
			throw new AdempiereException(Msg.getMsg(getCtx(), "NotActiveDatabaseView"));

		return validateDatabaseView(getCtx(), table, get_TrxName(), getProcessInfo());
	}

	/**
	 * Create or update DB view with view definition from AD_ViewComponent.<br/>
	 * The view is replaced by the database function / procedure <code>alterview(tablename, viewddl)</code>
	 * (db/postgresql/functions/alterview.sql, db/oracle/functions/alterview.sql): when the column list
	 * changes, PostgreSQL saves, drops and recreates the views that depend on it; Oracle recompiles them.
	 * @param ctx
	 * @param table
	 * @param trxName
	 * @param pi
	 * @return info message
	 * @throws Exception if create/update view fail
	 */
	public static String validateDatabaseView(Properties ctx, MTable table, String trxName, ProcessInfo pi) throws Exception
	{
		String viewDDL = getViewDDL(ctx, table);

		// Statement for this database; Convert.convert does not log it to the migration script
		String nativeDDL = viewDDL;
		if (!DB.isOracle())
		{
			String[] converted = DB.getDatabase().getConvert().convert(viewDDL);
			if (converted == null || converted.length != 1)
				throw new AdempiereException(Msg.getMsg(ctx, "FailedCreateOrReplaceView") + ": " + viewDDL);
			nativeDDL = converted[0];
		}

		Trx trx = Trx.get(trxName, true);
		Connection conn = trx.getConnection();
		Clob clob = null;
		try (CallableStatement cs = conn.prepareCall("{call alterview(?, ?)}"))
		{
			cs.setString(1, table.getTableName());
			if (DB.isOracle())
			{
				// a VARCHAR2 bind is limited to 32 KB in PL/SQL
				clob = conn.createClob();
				clob.setString(1, nativeDDL);
				cs.setClob(2, clob);
			}
			else
				cs.setString(2, nativeDDL);
			cs.execute();
		}
		catch (SQLException e)
		{
			if (pi != null)
				pi.addLog(0, null, null, nativeDDL);
			throw new AdempiereException(Msg.getMsg(ctx, "FailedCreateOrReplaceView") + ": " + e.getLocalizedMessage(), e);
		}
		finally
		{
			if (clob != null)
				clob.free();
		}
		if (pi != null)
			pi.addLog(0, null, null, nativeDDL);

		logMigrationScript(table.getTableName(), viewDDL, nativeDDL);

		return Msg.getMsg(ctx, "CreatedOrReplacedViewSuccess");
	}

	/**
	 * Build CREATE OR REPLACE VIEW statement (Oracle syntax) from AD_ViewComponent and AD_ViewColumn
	 * @param ctx
	 * @param table view
	 * @return CREATE OR REPLACE VIEW statement
	 */
	public static String getViewDDL(Properties ctx, MTable table)
	{
		StringBuilder sb = new StringBuilder("CREATE OR REPLACE VIEW ").append(table.getTableName());
		//
		MViewComponent[] m_vcs = table.getViewComponent(true);
		if (m_vcs == null || m_vcs.length == 0)
			throw new AdempiereException(Msg.getMsg(ctx, "NoViewComponentsSpecified"));

		MViewColumn[] vCols = null;
		for (int i = 0; i < m_vcs.length; i++)
		{
			MViewComponent vc = m_vcs[i];
			if (i > 0)
			{
				sb.append(" UNION ");
				if (vc.isUnionAll())
					sb.append(" ALL ");
			}
			else
			{
				vCols = vc.getColumns(true);
				if (vCols == null || vCols.length == 0)
					throw new AdempiereException(Msg.getMsg(ctx, "NoViewColumnsSpecified"));

				boolean right = false;
				for (int j = 0; j < vCols.length; j++)
				{
					if (vCols[j].getColumnName().equals("*"))
						break;
					if (j == 0)
					{
						sb.append("(");
						right = true;
					}
					else
						sb.append(", ");
					sb.append(vCols[j].getColumnName());
				}

				if (right)
					sb.append(")");
				sb.append(" AS ");
			}

			sb.append(vc.getSelect(false, vCols));
		}
		return sb.toString();
	}

	/**
	 * Log the view change to the migration script, when migration script logging is on.<br/>
	 * Oracle: the CREATE OR REPLACE VIEW itself (it does not drop the views that depend on it).<br/>
	 * PostgreSQL: SELECT alterview(...), which keeps the views that depend on it.
	 * @param tableName view
	 * @param viewDDL statement in Oracle syntax
	 * @param nativeDDL statement for the current database
	 */
	private static void logMigrationScript(String tableName, String viewDDL, String nativeDDL)
	{
		if (!Convert.isLogMigrationScript())
			return;
		String pgDDL;
		if (DB.isPostgreSQL())
			pgDDL = nativeDDL;
		else
			pgDDL = Database.getDatabase(Database.DB_POSTGRESQL).getConvert().convert(viewDDL)[0];
		Convert.logMigrationScript(viewDDL, "SELECT alterview(" + DB.TO_STRING(tableName) + ", " + DB.TO_STRING(pgDDL) + ") FROM dual");
	}
}
