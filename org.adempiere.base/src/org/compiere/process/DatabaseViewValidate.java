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

import java.sql.Clob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Properties;
import java.util.logging.Level;

import org.adempiere.exceptions.AdempiereException;
import org.compiere.db.AdempiereDatabase;
import org.compiere.db.Database;
import org.compiere.dbPort.Convert;
import org.compiere.model.MTable;
import org.compiere.model.MViewColumn;
import org.compiere.model.MViewComponent;
import org.compiere.util.CLogger;
import org.compiere.util.DB;
import org.compiere.util.Msg;
import org.compiere.util.Trx;

/**
 * Process to create or update DB view with view definition from AD_ViewComponent
 */
@org.adempiere.base.annotation.Process
public class DatabaseViewValidate extends SvrProcess {

	/** Logger for the static methods */
	private static final CLogger s_log = CLogger.getCLogger(DatabaseViewValidate.class);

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
	 * changes, PostgreSQL saves, drops and recreates the views that depend on it; Oracle recompiles them.<br/>
	 * On PostgreSQL the recreated views stay locked until trxName commits: in a 2Pack import that is the
	 * end of the pack unless SysConfig 2PACK_COMMIT_DDL=Y.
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

		// the caller's transaction; without one (or with a name that is not open) a local one,
		// committed here, as DB.executeUpdate did with trxName null
		Trx trx = trxName != null ? Trx.get(trxName, false) : null;
		boolean localTrx = trx == null;
		if (localTrx)
			trx = Trx.get(Trx.createTrxName("DatabaseViewValidate"), true);
		try
		{
			callAlterView(ctx, trx.getConnection(), table.getTableName(), nativeDDL, pi);
			if (localTrx)
				trx.commit(true);
		}
		catch (Exception e)
		{
			if (localTrx)
				trx.rollback();
			throw e;
		}
		finally
		{
			if (localTrx)
				trx.close();
		}
		if (pi != null)
			pi.addLog(0, null, null, nativeDDL);

		logMigrationScript(table.getTableName(), viewDDL, nativeDDL);

		return Msg.getMsg(ctx, "CreatedOrReplacedViewSuccess");
	}

	/**
	 * Call the database function / procedure alterview(tablename, viewddl)
	 * @param ctx
	 * @param conn connection of the transaction
	 * @param tableName view
	 * @param nativeDDL CREATE OR REPLACE VIEW statement for the current database
	 * @param pi process info, may be null
	 */
	private static void callAlterView(Properties ctx, Connection conn, String tableName, String nativeDDL, ProcessInfo pi)
	{
		Clob clob = null;
		// Oracle: procedure call; PostgreSQL: plain SELECT of the function, independent of the
		// driver's escapeSyntaxCallMode (with call / callIfNoReturn {call} would issue CALL, which fails for a function)
		try (PreparedStatement ps = DB.isOracle() ? conn.prepareCall("{call alterview(?, ?)}") : conn.prepareStatement("SELECT alterview(?, ?)"))
		{
			ps.setString(1, tableName);
			if (DB.isOracle())
			{
				// a VARCHAR2 bind is limited to 32 KB in PL/SQL
				clob = conn.createClob();
				clob.setString(1, nativeDDL);
				ps.setClob(2, clob);
			}
			else
				ps.setString(2, nativeDDL);
			ps.execute();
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
			{
				// do not let a failing free() hide the error of the call
				try
				{
					clob.free();
				}
				catch (SQLException e)
				{
					s_log.log(Level.WARNING, "Cannot free CLOB", e);
				}
			}
		}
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

				// with a * column the view takes its column names from the select: no column list
				boolean hasStar = false;
				for (MViewColumn vCol : vCols)
				{
					if (vCol.getColumnName().equals("*"))
					{
						hasStar = true;
						break;
					}
				}
				if (!hasStar)
				{
					sb.append("(");
					for (int j = 0; j < vCols.length; j++)
					{
						if (j > 0)
							sb.append(", ");
						sb.append(vCols[j].getColumnName());
					}
					sb.append(")");
				}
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
		String pgDDL = null;
		if (DB.isPostgreSQL())
			pgDDL = nativeDDL;
		else
		{
			AdempiereDatabase pgDB = Database.getDatabase(Database.DB_POSTGRESQL);
			if (pgDB != null)
				pgDDL = pgDB.getConvert().convert(viewDDL)[0];
		}
		if (pgDDL == null)
		{
			// the view is already replaced: do not fail, leave a note in the PostgreSQL script
			s_log.warning("PostgreSQL provider not available, view " + tableName + " not logged to the PostgreSQL migration script");
			Convert.logMigrationScript(viewDDL, "-- PostgreSQL provider not available: run Database View Validate for " + tableName);
			return;
		}
		Convert.logMigrationScript(viewDDL, "SELECT alterview(" + DB.TO_STRING(tableName) + ", " + DB.TO_STRING(pgDDL) + ") FROM dual");
	}
}
