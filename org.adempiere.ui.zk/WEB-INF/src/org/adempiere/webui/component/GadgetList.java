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
package org.adempiere.webui.component;

import org.adempiere.webui.LayoutUtils;
import org.zkoss.zul.A;
import org.zkoss.zul.Div;

/**
 * Minimal list of links for dashboard gadgets (Recent Items, Views).
 * Renders a div with one link per item, without layout wrappers:
 * <pre>
 * &lt;div class="gadget-list"&gt;
 *   &lt;a class="gadget-list-item"&gt;&lt;i class="z-icon-..."&gt;&lt;/i&gt;Label&lt;/a&gt;
 * &lt;/div&gt;
 * </pre>
 * Themes style the list through the classes {@link #SCLASS} and {@link #ITEM_SCLASS}.
 */
public class GadgetList extends Div {

	private static final long serialVersionUID = 4917023864563920917L;

	/** Style class of the list */
	public static final String SCLASS = "gadget-list";
	/** Style class of a list item */
	public static final String ITEM_SCLASS = "gadget-list-item";

	/**
	 * Default constructor
	 */
	public GadgetList() {
		super();
		setSclass(SCLASS);
	}

	/**
	 * Add a link item at the end of the list.
	 * @param label item text
	 * @param iconSclass font icon class, or null
	 * @param image image URL, used when iconSclass is null; may be null
	 * @return the new link, for event listeners and attributes
	 */
	public A appendItem(String label, String iconSclass, String image) {
		A item = new A(label);
		item.setSclass(ITEM_SCLASS);
		if (iconSclass != null)
			item.setIconSclass(iconSclass);
		else if (image != null)
			item.setImage(image);
		appendChild(item);
		return item;
	}

	/**
	 * Add a link item with an extra style class.
	 * @param label item text
	 * @param iconSclass font icon class, or null
	 * @param image image URL, used when iconSclass is null; may be null
	 * @param sclass extra style class, e.g. the gadget's own item class
	 * @return the new link
	 */
	public A appendItem(String label, String iconSclass, String image, String sclass) {
		A item = appendItem(label, iconSclass, image);
		if (sclass != null)
			LayoutUtils.addSclass(sclass, item);
		return item;
	}
}
