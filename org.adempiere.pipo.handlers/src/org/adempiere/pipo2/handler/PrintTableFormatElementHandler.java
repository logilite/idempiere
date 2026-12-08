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

import org.compiere.model.I_AD_PrintTableFormat;

/**
 * Pack out handler of the print table format: the fonts, colors and image it uses go first (IDEMPIERE-7236)
 */
public class PrintTableFormatElementHandler extends ReferencingPOElementHandler {

	public PrintTableFormatElementHandler() {
		super(I_AD_PrintTableFormat.Table_Name, new String[] {
				I_AD_PrintTableFormat.COLUMNNAME_Funct_PrintFont_ID,
				I_AD_PrintTableFormat.COLUMNNAME_Hdr_PrintFont_ID,
				I_AD_PrintTableFormat.COLUMNNAME_FunctBG_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_FunctFG_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_HdrLine_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_HdrTextBG_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_HdrTextFG_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_Line_PrintColor_ID,
				I_AD_PrintTableFormat.COLUMNNAME_AD_Image_ID},
			null);
	}
}
