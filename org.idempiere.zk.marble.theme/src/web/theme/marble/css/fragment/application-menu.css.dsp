<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>

<%-- menu item link --%>
.menu-href {
	font-size: var(--zk-typescale-body-medium-size);
	font-weight: var(--zk-font-weight-regular);
	color: var(--zk-appmenu-link-color) !important;
	text-decoration: none !important;
	padding-right: 4px;
}
.menu-href:hover, .menu-href:active {
	text-decoration: none !important;
	background: var(--zk-appmenu-link-hover-background-color);
	color: var(--zk-appmenu-link-hover-color);
}
.menu-href img {
	padding: 2px;
	padding-right: 4px;
	width: 16px;
	height: 16px;
}
.menu-href-newbtn img {
	width: var(--zk-icon-size-xs);
	height: var(--zk-icon-size-xs);
}
.menu-href [class^="z-icon-"] {
	font-size: var(--zk-icon-size-md);
	color: var(--zk-appmenu-link-color);	
	padding-right: 4px;
	text-align: center;
}
.menu-href [class^="z-icon-"]:before {
	width: 14px;
}
.menu-href-newbtn.z-toolbarbutton [class^="z-icon-"] {
	font-size: var(--zk-icon-size-md);
	color: var(--zk-appmenu-link-color);
}
<%-- New record button after a window in the menu tree: the same 24px control as in the global search
     list (Marble's toolbar button minimum is 36px, which made those rows 39px high) --%>
.menu-href-newbtn.z-toolbarbutton {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	box-sizing: border-box;
	width: var(--zk-spacing-6);
	min-width: 0;
	height: var(--zk-spacing-6);
	min-height: 0;
	margin: 0;
	padding: 0;
	border-radius: var(--zk-shape-button);
}
.menu-href-newbtn.z-toolbarbutton .z-toolbarbutton-content {
	display: inline-flex;
	align-items: center;
	justify-content: center;
}
.link {
	cursor:pointer;
	padding: 2px 2px 4px 4px;
	border: none !important;
}

<%-- combo search box for tree --%>
.tree-search-combo .z-comboitem-img img {
	width: 16px;
	height: 16px;
}

<%-- search panel for menu tree (deprecated) --%>
.menu-search-panel .z-comboitem-image { 
	padding-bottom:4px; 
}
.menu-search-panel-container .z-panel-body {
	background-color: transparent;
}
.menu-search-panel-container .z-panel-top .z-toolbar.z-toolbar-panel {
	padding-bottom: 0px;
	padding-top: 8px;
}
.menu-search-toggle-box {
	display: inline-block;
	border: 1px solid var(--zk-appmenu-search-toggle-border-color);			
}
.menu-search-toggle-box .z-toolbarbutton-hover {
	border: none;
}
.menu-search-toggle-off {
	margin:0px; 
	padding: 1px 4px 1px 4px;
	border-radius: 0px;
}
.menu-search-toggle-on {
	margin:0px !important;
	padding: 1px 4px 1px 4px !important;
	border-radius: 0px;
}
.menu-search-toggle-on img, .menu-search-toggle-off img {
	height: 16px;
	width: 16px;
}

<%-- panel for menu tree --%>
.menu-panel .z-toolbar-panel {
	padding-right: 0;
}
.menu-panel {
	width: 100% !important;
	height: 100% !important;
	position: relative !important;
}
.menu-panel .z-tree {
	border: none !important;
	width: 100%;
}
<%-- menu tree (header popup): rows as the global search list (row height, no lines, no hover fade,
     New button at the right end), one 8px padding around the tree --%>
.desktop-menu-popup > .z-popup-content {
	padding: var(--zk-spacing-2);
}
.menu-panel .z-panelchildren {
	padding: 0;
}
<%-- room for the scrollbar is kept, so the New buttons do not move when expanded folders need one --%>
.menu-panel .z-tree-body {
	scrollbar-gutter: stable;
}
<%-- only the tree scrolls: while a folder expands the tree is taller for a moment, until ZK sizes it
     again, and the panel around tree and footer showed its own scrollbar next to both --%>
.menu-panel > .z-panel-body,
.desktop-menu-popup > .z-popup-content {
	overflow: hidden;
}
.menu-panel .z-treerow {
	border: 0;
	transition: none;
}
.menu-panel .z-treerow > .z-treecell {
	height: var(--zk-list-item-height);
}
.menu-panel .z-treecell-content {
	align-items: center;
}
.menu-panel .menu-href-newbtn.z-toolbarbutton {
	margin-left: auto;
	margin-right: var(--zk-spacing-1);
}

<%-- global search (document and application menu) --%>
<%-- current selected document link --%>
.document-search-current-link {
	background-image:url(${c:encodeThemeURL('~./zul/img/tree/item-sel.gif')});
}
.global-search-box.z-bandbox > .z-bandbox-button {
	width: 24px;
}
.global-search-tabpanel {
	width: 600px;
}
@media screen and (max-width: 649px) {
	.global-search-box.z-bandbox-popup {
		width: 90% !important;
	}
	.global-search-tabpanel {
		width: 100%;
	}
}
.global-search-box.z-bandbox {
	width: 180px;
}
.global-search-box.z-bandbox > input.z-bandbox-input {
	width: 180px;
}
@media screen and (min-width: 500px) {
	.global-search-box.z-bandbox {
		width: 200px;
	}
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 200px;
	}
}
@media screen and (min-width: 768px) {
	.global-search-box.z-bandbox {
		width: 250px;
	}
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 250px;
	}
}
@media screen and (min-width: 1024px) {
	.global-search-box.z-bandbox {
		width: 300px;
	}
	.global-search-box.z-bandbox > input.z-bandbox-input {
		width: 300px;
	}
}
.global-search-tabpanel .window-name.z-label {
	padding: 3px; 
	font-weight: var(--zk-font-weight-semibold); 
	display: inline-block;
}
.global-search-tabpanel .search-result.z-a {
	padding-left: 3px; 
	display: inline-block;
}
.global-search-tabpanel .highlight {
	background-color: var(--zk-appmenu-highlight-background-color);
}
<%-- global search, Menu tab (MenuSearchController listbox): rows as the dashboard lists (row height,
     16px icon, 8px gap), striped instead of a line under each row, no column dividers --%>
.global-search-tabpanel .z-listitem {
	border: 0;
	<%-- Marble fades the row background on hover (0.25s); while scrolling the pointer crosses many rows
	     and the fading rows look like flicker, so the list changes state at once --%>
	transition: none;
}
.global-search-tabpanel .fav-new-btn.z-toolbarbutton {
	transition: none;
}
<%-- room for the scrollbar is kept, so the buttons do not move when a search result fits without one --%>
.global-search-tabpanel .z-listbox-body {
	scrollbar-gutter: stable;
}
.global-search-tabpanel .z-listitem.z-listbox-odd {
	background-color: var(--zk-list-stripe-background-color);
}
.global-search-tabpanel .z-listitem > .z-listcell {
	height: var(--zk-list-item-height);
	padding: 0;
	border: 0;
}
<%-- icon, then the label; the cell writes a space between them (and highlighted search text as
     separate labels), so the label pieces keep their spaces and the icon margin sets the gap --%>
.global-search-tabpanel .z-listcell > .z-listcell-content {
	display: flex;
	align-items: center;
	padding: 0 var(--zk-spacing-1) 0 var(--zk-spacing-2);
	line-height: var(--zk-spacing-5);
}
.global-search-tabpanel .z-listcell-content > [class*="z-icon-"] {
	flex: 0 0 auto;
	width: var(--zk-icon-size-md);
	margin-right: var(--zk-spacing-2);
	font-size: var(--zk-icon-size-md);
}
.global-search-tabpanel .z-listcell-content > .z-label {
	white-space: pre-wrap;
}
<%-- New and favourite buttons, in the row's one cell (menu-search-list-item): one small control
     each, pushed to the right end of the row; the star stays last, New (windows only) before it --%>
.menu-search-list-item .fav-new-btn.z-toolbarbutton {
	flex: none;
	box-sizing: border-box;
	width: var(--zk-control-height-sm);
	min-width: 0;
	height: var(--zk-control-height-sm);
	min-height: 0;
	padding: 0;
	border: 0;
	border-radius: var(--zk-shape-button);
}
.menu-search-list-item .fav-new-btn.z-toolbarbutton:first-of-type {
	margin-left: auto;
}
.menu-search-list-item .fav-new-btn.z-toolbarbutton + .fav-new-btn.z-toolbarbutton {
	margin-left: var(--zk-spacing-1);
}
.menu-search-list-item .fav-new-btn.z-toolbarbutton [class*="z-icon-"] {
	font-size: var(--zk-icon-size-md);
}

<%-- dropdown menu item --%>
.z-menu-noimage.z-menupopup .z-menu-content > img.z-menu-image {
	display: none;
}
.z-menu-noimage.z-menupopup .z-menuitem-content > img.z-menuitem-image {
	display: none;
}
.z-menu-noimage.z-menupopup > .z-menupopup-separator {
	display: none;
}
.z-menuitem.selected .z-menuitem-text {
	font-weight: var(--zk-font-weight-semibold);
}
