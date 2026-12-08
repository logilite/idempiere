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

import org.compiere.model.I_AD_UserQuery;

/**
 * Pack out handler of the user query: its window, tab and table go first (IDEMPIERE-7236)
 */
public class UserQueryElementHandler extends ReferencingPOElementHandler {

	public UserQueryElementHandler() {
		super(I_AD_UserQuery.Table_Name, new String[] {
				I_AD_UserQuery.COLUMNNAME_AD_Window_ID,
				I_AD_UserQuery.COLUMNNAME_AD_Tab_ID,
				I_AD_UserQuery.COLUMNNAME_AD_Table_ID},
			null);
	}
}
