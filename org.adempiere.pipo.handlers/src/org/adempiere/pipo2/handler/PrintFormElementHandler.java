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

import org.compiere.model.I_AD_PrintForm;

/**
 * Pack out handler of the print form: the print formats it uses go first (IDEMPIERE-7236)
 */
public class PrintFormElementHandler extends ReferencingPOElementHandler {

	public PrintFormElementHandler() {
		super(I_AD_PrintForm.Table_Name, new String[] {
				I_AD_PrintForm.COLUMNNAME_Invoice_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Order_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Shipment_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Remittance_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Project_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Distrib_Order_PrintFormat_ID,
				I_AD_PrintForm.COLUMNNAME_Manuf_Order_PrintFormat_ID},
			null);
	}
}
