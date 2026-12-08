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

import org.compiere.model.I_AD_Scheduler;
import org.compiere.model.I_AD_Scheduler_Para;

/**
 * Pack out handler of the scheduler: its schedule, process, print format and table go first, the scheduler parameters inside it (IDEMPIERE-7236)
 */
public class SchedulerElementHandler extends ReferencingPOElementHandler {

	public SchedulerElementHandler() {
		super(I_AD_Scheduler.Table_Name, new String[] {
				I_AD_Scheduler.COLUMNNAME_AD_Schedule_ID,
				I_AD_Scheduler.COLUMNNAME_AD_Process_ID,
				I_AD_Scheduler.COLUMNNAME_AD_PrintFormat_ID,
				I_AD_Scheduler.COLUMNNAME_AD_Table_ID},
			new String[] {I_AD_Scheduler_Para.Table_Name});
	}
}
