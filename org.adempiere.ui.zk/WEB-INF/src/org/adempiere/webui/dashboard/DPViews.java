/******************************************************************************
 * Copyright (C) 2008 Elaine Tan                                              *
 * Copyright (C) 2008 Idalica Corporation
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
package org.adempiere.webui.dashboard;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

import org.adempiere.webui.apps.AEnv;
import org.adempiere.webui.component.GadgetList;
import org.adempiere.webui.component.Window;
import org.adempiere.webui.panel.ADForm;
import org.adempiere.webui.session.SessionManager;
import org.adempiere.webui.theme.ThemeManager;
import org.adempiere.webui.util.Icon;
import org.adempiere.webui.window.InfoSchedule;
import org.compiere.model.MAttachment;
import org.compiere.model.MInfoWindow;
import org.compiere.model.MRole;
import org.compiere.model.MSysConfig;
import org.compiere.model.MUserDefInfo;
import org.compiere.model.Query;
import org.compiere.model.SystemIDs;
import org.compiere.util.Env;
import org.compiere.util.Msg;
import org.compiere.util.Util;
import org.zkoss.zk.ui.Component;
import org.zkoss.zk.ui.event.Event;
import org.zkoss.zk.ui.event.EventListener;
import org.zkoss.zk.ui.event.Events;
import org.zkoss.zul.A;

/**
 * Dashboard gadget: List of Info views
 * @author Elaine
 * @date November 20, 2008
 */
public class DPViews extends DashboardPanel implements EventListener<Event> {
	/**
	 * generated serial id
	 */
	private static final long serialVersionUID = 8375414665766937581L;

	/** Item link attribute holding the action: InfoAccount, InfoSchedule or the info window name */
	private static final String ACTION_ATTR = "DPViews.action";

	/**
	 * Default constructor
	 */
	public DPViews()
	{
		super();
		setSclass("views-box");
		this.appendChild(createViewPanel());
	}

	/**
	 * Layout panel
	 * @return {@link GadgetList}
	 */
	private GadgetList createViewPanel()
	{
		GadgetList vbox = new GadgetList();
		boolean fontIcon = ThemeManager.isUseFontIconForImage();

		if (MSysConfig.getBooleanValue(MSysConfig.DPViews_ShowInfoAccount, true, Env.getAD_Client_ID(Env.getCtx()))
				&& MRole.getDefault().isShowAcct() && MRole.getDefault().isAllow_Info_Account())
		{
			addItem(vbox, "InfoAccount", Util.cleanAmp(Msg.getMsg(Env.getCtx(), "InfoAccount")),
					fontIcon ? Icon.getIconSclass(Icon.INFO_ACCOUNT) : null,
					fontIcon ? null : ThemeManager.getThemeResource("images/InfoAccount16.png"));
		}
		if (MSysConfig.getBooleanValue(MSysConfig.DPViews_ShowInfoSchedule, true, Env.getAD_Client_ID(Env.getCtx()))
				&& MRole.getDefault().isAllow_Info_Schedule())
		{
			addItem(vbox, "InfoSchedule", Util.cleanAmp(Msg.getMsg(Env.getCtx(), "InfoSchedule")),
					fontIcon ? Icon.getIconSclass(Icon.INFO_SCHEDULE) : null,
					fontIcon ? null : ThemeManager.getThemeResource("images/InfoSchedule16.png"));
		}

		List<MInfoWindow> listAll = new Query(Env.getCtx(), MInfoWindow.Table_Name, "IsValid='Y'", null)
				.setOnlyActiveRecords(true)
				.list();

		MInfoWindow[] infosAll = listAll.toArray(new MInfoWindow[listAll.size()]);

		List<ListInfoWindow> selectedInfoWindows = new ArrayList<ListInfoWindow>();

		for (int i = 0; i < infosAll.length; i++) 
		{
			MInfoWindow info = infosAll[i];
			if (MInfoWindow.get(info.getAD_InfoWindow_ID(), null) != null)
			{
				MUserDefInfo userDef = MUserDefInfo.getBestMatch(Env.getCtx(), info.getAD_InfoWindow_ID());

				if (userDef != null) {

					if ((info.isShowInDashboard() && Util.isEmpty(userDef.getIsShowInDashboard())) || (!Util.isEmpty(userDef.getIsShowInDashboard()) && userDef.getIsShowInDashboard().equals(MUserDefInfo.ISSHOWINDASHBOARD_Yes))) {
						int seqNo = userDef.getSeqNo() > 0 ? userDef.getSeqNo() : info.getSeqNo();
						selectedInfoWindows.add(new ListInfoWindow(info, seqNo));
					}
				}
				else if (info.isShowInDashboard())
					selectedInfoWindows.add(new ListInfoWindow(info, info.getSeqNo()));
			}
		}

		Collections.sort(selectedInfoWindows, new SeqNoComparator());

		for (ListInfoWindow so : selectedInfoWindows) {
			MInfoWindow info = so.getInfoWindow();
			if (MInfoWindow.get(info.getAD_InfoWindow_ID(), null) != null)
			{
				// Load User Def
				String name = info.get_Translation("Name");
				String image = (Util.isEmpty(info.getImageURL()) ? "Info16.png" : info.getImageURL());

				MUserDefInfo userDef = MUserDefInfo.getBestMatch(Env.getCtx(), info.getAD_InfoWindow_ID());
				if(userDef != null) {

					if (!Util.isEmpty(userDef.getName()))
						name = userDef.getName();
					if (!Util.isEmpty(userDef.getImageURL()))
						image = userDef.getImageURL();
				} 

				String iconSclass = null;
				String imageUrl = null;
				if (MAttachment.isAttachmentURLPath(image))
				{
					imageUrl = MAttachment.getImageAttachmentURLFromPath(null, image);
				}
				else if (image.indexOf("://") > 0)
				{
					imageUrl = image;
				}
				else if (fontIcon) 
				{
					if (image.endsWith("16.png"))
						image = image.replace("16.png", "");
					else if (image.endsWith("24.png"))
						image = image.replace("24.png", "");					
					else if (image.endsWith(".png"))
						image = image.replace(".png", "");
					iconSclass = Icon.getIconSclass(image);
				}
				else
				{
					imageUrl = ThemeManager.getThemeResource("images/" + image);
				}
				addItem(vbox, info.getName(), name, iconSclass, imageUrl);
			}
		}

		return vbox;
	}

	/**
	 * Add one view link to the list
	 * @param list gadget list
	 * @param action InfoAccount, InfoSchedule or the info window name, see {@link #onEvent(Event)}
	 * @param label link text
	 * @param iconSclass font icon class, or null
	 * @param image image URL, or null
	 */
	private void addItem(GadgetList list, String action, String label, String iconSclass, String image)
	{
		A item = list.appendItem(label, iconSclass, image, "link");
		item.setAttribute(ACTION_ATTR, action);
		item.addEventListener(Events.ON_CLICK, this);
	}

	@Override
	public void onEvent(Event event)
	{
		Component comp = event.getTarget();
		String eventName = event.getName();

		if(eventName.equals(Events.ON_CLICK))
		{
			if(comp instanceof A && comp.getAttribute(ACTION_ATTR) != null)
			{
				String actionCommand = (String) comp.getAttribute(ACTION_ATTR);

				if (actionCommand.equals("InfoAccount"))
				{
					ADForm form = ADForm.openForm(SystemIDs.FORM_ACCOUNT_INFO);
					form.setAttribute(Window.MODE_KEY, form.getWindowMode());
					AEnv.showWindow(form);
				}
				else if (actionCommand.equals("InfoSchedule"))
				{
					InfoSchedule is = new InfoSchedule(null, false);
					is.setAttribute(Window.MODE_KEY, Mode.EMBEDDED);
					AEnv.showWindow(is);
				}
				else
				{
					int infoWindowID = new Query(Env.getCtx(), MInfoWindow.Table_Name, "Name = ?", null)
					.setParameters(actionCommand)
					.setOnlyActiveRecords(true)
					.firstIdOnly();

					if (infoWindowID<=0)
						return;
					
					SessionManager.getAppDesktop().openInfo(infoWindowID);
				}
			}
		}
	}

	/**
	 * Info Window to be displayed in the panel
	 * @author nmicoud
	 */ 
	private class ListInfoWindow {

		MInfoWindow iw = null;
		int seqNo = 0;

		/**
		 * @param infoWindow
		 * @param seqNo
		 */
		public ListInfoWindow(MInfoWindow infoWindow, int seqNo) {
			iw = infoWindow;
			this.seqNo = seqNo;
		}

		/**
		 * @return Sequence Number
		 */
		public int getSeqNo() {
			return seqNo;
		}

		/**
		 * @return MInfoWindow
		 */
		public MInfoWindow getInfoWindow() {
			return iw;
		}
	}

	/**
	 * @author nmicoud
	 * IDEMPIERE-4946 Implement InfoWindow SeqNo customization
	 */
	public static class SeqNoComparator implements Comparator<ListInfoWindow> {
		@Override
		public int compare(ListInfoWindow iw1, ListInfoWindow iw2) {
			return (Integer.valueOf(iw1.getSeqNo())).compareTo(Integer.valueOf(iw2.getSeqNo()));
		}
	}
}
