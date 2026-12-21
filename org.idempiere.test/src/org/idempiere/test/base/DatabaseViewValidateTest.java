/***********************************************************************
 * This file is part of iDempiere ERP Open Source                      *
 * http://www.idempiere.org                                            *
 *                                                                     *
 * Copyright (C) Contributors                                          *
 *                                                                     *
 * This program is free software; you can redistribute it and/or      *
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
package org.idempiere.test.base;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.adempiere.exceptions.DBException;
import org.compiere.model.MTable;
import org.compiere.model.MViewComponent;
import org.compiere.process.DatabaseViewValidate;
import org.compiere.util.DB;
import org.compiere.util.Env;
import org.idempiere.test.AbstractTestCase;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.parallel.Isolated;

/**
 * IDEMPIERE-5819: Database View Validate (and 2Pack import of a dictionary view) keeps the views that
 * depend on the view when its column list changes (database function alterview).<br/>
 * The drop / recreate tests run on PostgreSQL only: Oracle commits DDL, so they could not be rolled back.
 */
@Isolated
public class DatabaseViewValidateTest extends AbstractTestCase
{
	/** core dictionary view with view components and no dependent views */
	private static final String VIEW = "AD_Org_v";
	private static final String DEP1 = "test_alterview_dep1";
	private static final String DEP2 = "test_alterview_dep2";

	@Test
	public void testGetViewDDL()
	{
		MTable table = MTable.get(Env.getCtx(), VIEW);
		assertNotNull(table, "View " + VIEW + " not found");
		String ddl = DatabaseViewValidate.getViewDDL(Env.getCtx(), table);
		String firstColumn = table.getViewComponent(true)[0].getColumns(true)[0].getColumnName();
		assertTrue(ddl.startsWith("CREATE OR REPLACE VIEW " + VIEW + "(" + firstColumn + ", "), ddl);
		assertTrue(ddl.contains(") AS "), ddl);
	}

	@Test
	public void testColumnOrderChangeKeepsDependentViews() throws Exception
	{
		if (!DB.isPostgreSQL())
			return;	// PostgreSQL only: Oracle commits DDL, it could not be rolled back
		String trxName = getTrxName();
		MTable table = MTable.get(Env.getCtx(), VIEW);
		MViewComponent[] components = table.getViewComponent(true);
		String firstColumn = components[0].getColumns(true)[0].getColumnName().toLowerCase();

		// two levels of hand-written dependent views, one with a table grant and a column grant
		DB.executeUpdateEx("CREATE VIEW " + DEP1 + " AS SELECT * FROM " + VIEW, trxName);
		DB.executeUpdateEx("CREATE VIEW " + DEP2 + " AS SELECT * FROM " + DEP1, trxName);
		DB.executeUpdateEx("GRANT SELECT ON " + DEP1 + " TO PUBLIC", trxName);
		DB.executeUpdateEx("GRANT SELECT (" + firstColumn + ") ON " + DEP2 + " TO PUBLIC", trxName);

		// move the database view away from the dictionary order: reverse its columns
		String reversed = DB.getSQLValueStringEx(trxName,
				"SELECT 'CREATE OR REPLACE VIEW " + VIEW + " AS SELECT ' || string_agg(quote_ident(attname), ', ' ORDER BY attnum DESC)"
				+ " || ' FROM (' || rtrim(rtrim(pg_get_viewdef(to_regclass(?))), ';') || ') x'"
				+ " FROM pg_attribute WHERE attrelid = to_regclass(?) AND attnum > 0 AND NOT attisdropped",
				VIEW.toLowerCase(), VIEW.toLowerCase());
		DB.getSQLValueStringEx(trxName, "SELECT alterview(?, ?)", VIEW, reversed);
		assertNotEquals(firstColumn, getFirstColumn(VIEW, trxName), "Database view was not reordered");

		// rebuild from the dictionary: drop path, the dependent views must survive
		DatabaseViewValidate.validateDatabaseView(Env.getCtx(), table, trxName, null);

		assertEquals(firstColumn, getFirstColumn(VIEW, trxName), "View not rebuilt in dictionary order");
		assertEquals(1, DB.getSQLValueEx(trxName, "SELECT COUNT(*) FROM pg_class WHERE relname = ? AND relkind = 'v'", DEP1));
		assertEquals(1, DB.getSQLValueEx(trxName, "SELECT COUNT(*) FROM pg_class WHERE relname = ? AND relkind = 'v'", DEP2));
		assertTrue(DB.getSQLValueEx(trxName, "SELECT COUNT(*) FROM " + DEP2) >= 0, "Dependent view not queryable");
		assertEquals(1, DB.getSQLValueEx(trxName,
				"SELECT COUNT(*) FROM pg_class c, aclexplode(c.relacl) a WHERE c.relname = ? AND a.grantee = 0 AND a.privilege_type = 'SELECT'", DEP1),
				"Table grant of dependent view lost");
		assertEquals(1, DB.getSQLValueEx(trxName,
				"SELECT COUNT(*) FROM pg_attribute at, aclexplode(at.attacl) a WHERE at.attrelid = to_regclass(?) AND at.attname = ? AND a.grantee = 0",
				DEP2, firstColumn),
				"Column grant of dependent view lost");
	}

	@Test
	public void testRemovedColumnUsedByDependentViewFails()
	{
		if (!DB.isPostgreSQL())
			return;	// PostgreSQL only: Oracle commits DDL, it could not be rolled back
		String trxName = getTrxName();
		MTable table = MTable.get(Env.getCtx(), VIEW);
		String firstColumn = table.getViewComponent(true)[0].getColumns(true)[0].getColumnName().toLowerCase();
		DB.executeUpdateEx("CREATE VIEW " + DEP1 + " AS SELECT " + firstColumn + " FROM " + VIEW, trxName);

		// a definition without the column the dependent view uses
		DBException e = assertThrows(DBException.class, () -> DB.getSQLValueStringEx(trxName,
				"SELECT alterview(?, ?)", VIEW, "CREATE OR REPLACE VIEW " + VIEW + " AS SELECT 1 AS dummy"));
		assertTrue(e.getMessage().contains(DEP1), e.getMessage());
	}

	private String getFirstColumn(String view, String trxName)
	{
		return DB.getSQLValueStringEx(trxName,
				"SELECT attname FROM pg_attribute WHERE attrelid = to_regclass(?) AND attnum = 1", view.toLowerCase());
	}
}
