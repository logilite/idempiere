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

import org.compiere.model.I_AD_CtxHelp;
import org.compiere.model.I_AD_CtxHelpMsg;

/**
 * Pack out handler of the context help: the context help messages inside it (IDEMPIERE-7236)
 */
public class CtxHelpElementHandler extends ReferencingPOElementHandler {

	public CtxHelpElementHandler() {
		super(I_AD_CtxHelp.Table_Name, null,
			new String[] {I_AD_CtxHelpMsg.Table_Name});
	}
}
