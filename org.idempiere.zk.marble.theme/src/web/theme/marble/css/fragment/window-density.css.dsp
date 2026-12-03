<%-- Marble: one density for the application content (windows, forms, grids, info windows, processes,
     the home dashboard and the header global search). Marble's default control height is 40px
     (iceblue_c: 24px); its built-in compact density (org.zkoss.theme.marble.density) applies to the whole
     page and also widens the side panels. Here the density tokens are restated for one scope, used by
     every rule below. The aliases are resolved where they are declared ([data-density] on <html>), so
     they are restated as well.
     Scope: :is(.desktop-tabpanel, .desktop-home-tabpanel, .global-search-box)
       .desktop-tabpanel       window / form / process tabs
       .desktop-home-tabpanel  home dashboard
       .global-search-box      header search box and its popup --%>
:is(.desktop-tabpanel, .desktop-home-tabpanel, .global-search-box) {
	--zk-control-height-xs: 22px;
	--zk-control-height-sm: 24px;
	--zk-control-height-md: 28px;
	--zk-control-height-lg: 36px;
	--zk-control-height-xl: 40px;

	--zk-control-height:         var(--zk-control-height-md);
	--zk-input-height:           var(--zk-control-height-md);
	--zk-button-height:          var(--zk-control-height-md);
	--zk-button-height-sm:       var(--zk-control-height-xs);
	--zk-button-height-lg:       calc(var(--zk-control-height-lg) - 2px);
	--zk-icon-button-size:       var(--zk-control-height-md);
	--zk-toolbar-height:         var(--zk-control-height-lg);
	--zk-menubar-height:         var(--zk-control-height-lg);
	--zk-menuitem-height:        var(--zk-control-height-md);
	--zk-tab-height:             var(--zk-control-height-lg);
	--zk-window-header-height:   var(--zk-control-height-xl);
	--zk-panel-header-height:    var(--zk-control-height-lg);
	--zk-groupbox-header-height: var(--zk-control-height-lg);
	--zk-notification-height:    var(--zk-control-height-lg);
	--zk-paging-control-size:    var(--zk-control-height-sm);
	--zk-carousel-arrow-size:    var(--zk-control-height-sm);

	--zk-input-button-width:     28px;
	--zk-header-padding-y:       6px;
	--zk-grid-cell-padding:      4px 8px;
	--zk-grid-detail-padding:    4px;
	--zk-listbox-cell-padding:   4px 8px;
	--zk-tree-cell-padding:      4px 8px;
	--zk-tree-header-padding:    4px 8px;
	--zk-group-padding-y:        4px;
	--zk-group-padding-x:        8px;
}
<%-- window tab strip sits outside the tab panels --%>
.desktop-tabbox {
	--zk-tab-height: 36px;
}
<%-- Marble toolbar buttons are a fixed 36px (not a density token) --%>
:is(.desktop-tabpanel, .desktop-home-tabpanel, .global-search-box) :is(.z-toolbarbutton, .z-toolbar-content) {
	min-height: var(--zk-icon-button-size);
}
:is(.desktop-tabpanel, .desktop-home-tabpanel, .global-search-box) .z-toolbarbutton {
	min-width: var(--zk-icon-button-size);
	height: var(--zk-icon-button-size);
}
<%-- Marble text areas have min-height 80px; let the field's rows decide, as in iceblue_c --%>
:is(.desktop-tabpanel, .desktop-home-tabpanel, .global-search-box) textarea.z-textbox {
	min-height: 0px;
	padding: 4px 8px;
}
<%-- window tab strip controls (home, tab list, collapse, help): Marble makes them 36px, taller than the
     strip, so the hover circle covered the strip line; the line also stopped where they start --%>
.desktop-tabbox > .window-container-toolbar {
	box-sizing: border-box;
	height: calc(var(--zk-tab-height) + 1px);
	min-height: 0px;
	align-items: center;
	background-color: var(--zk-tab-bg);
	border-bottom: 1px solid var(--zk-tab-border-color);
}
.desktop-tabbox > .window-container-toolbar > .z-toolbar-content {
	min-height: 0px;
}
.window-container-toolbar-btn.z-toolbarbutton {
	min-width: 28px;
	min-height: 28px;
	height: 28px;
}

<%-- global search popup: one level of padding (was 4px + 8px + 16px around the list) --%>
.z-bandbox-popup.global-search-box {
	padding: 0;
}
.z-bandbox-popup.global-search-box > .z-bandpopup {
	padding: var(--zk-spacing-2);
}
<%-- no frame around the tab content: its 1px border made the panels 1px too small for the tab,
     which gave them a second, nearly empty scrollbar next to the list's own --%>
.global-search-box .z-tabpanels {
	border: 0;
}
.global-search-box .global-search-tabpanel.z-tabpanel {
	padding: var(--zk-spacing-2) 0 0;
}
<%-- header: the menu tree button next to the search box gets the same height --%>
.desktop-header-left .z-button.btn-small {
	min-height: 28px;
	height: 28px;
}
