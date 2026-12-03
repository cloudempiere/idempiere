<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>

:root {
	/* Core CSS variables */
	<%-- Marble: one type scale; body text is Marble's body-medium (13px) on every screen size --%>
	--zk-base-font-size: var(--zk-typescale-body-medium-size);
	--zk-base-title-font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "Noto Sans", Helvetica, Arial, sans-serif, "Apple Color Emoji", "Segoe UI Emoji";
	--zk-base-content-font-family: var(--zk-base-title-font-family);

	--zk-color-primary: #0093F9;
	/* Marble: light tint of the primary color, so hover and checked states follow the brand presets
	   (org.zkoss.theme.marble.brand); 50% of #0093F9 on white is the former #7ac8ff */
	--zk-color-primary-light: color-mix(in srgb, var(--zk-color-primary) 50%, #ffffff);
	
	--zk-mask-background-color: #FFFFFF; /* #E0E1E3 */;
	--zk-mesh-cell-focus-box-shadow-color: transparent; /* var(--zk-color-primary); */
	--zk-toolbar-button-background-color: transparent;
    --zk-toolbar-button-checked-color: #fff; /* var(--zk-text-color-default3); */
    --zk-toolbar-button-checked-background-color: var(--zk-color-primary-light); /* var(--zk-color-primary); */

	/* Custom CSS variables */
	--zk-body-background-color: #f4f6f9;
	/* Marble: text colors resolve to the Marble role tokens (on-surface / on-surface-variant): one source of truth */
    --zk-body-text-color: var(--zk-color-on-surface);
    --zk-icon-font-family: FontAwesome;

	<%-- kept for plugin CSS that uses them; Marble has one body size (no screen-width tiers) --%>
	--zk-screen-font-size-x-large: var(--zk-base-font-size);
    --zk-screen-font-size-large: var(--zk-base-font-size);
    --zk-screen-font-size-medium: var(--zk-base-font-size);
    --zk-screen-font-size-small: var(--zk-base-font-size);
    --zk-mobile-font-size: var(--zk-typescale-body-large-size); <%-- Marble body-large (16px) for touch screens --%>

	<%-- Marble: icon size scale (Marble defines only per-component icon sizes). Font and mask icons take their
	     size from these tokens; text sizes come from --zk-typescale-*. No raw px font sizes outside :root. --%>
	--zk-icon-size-xs: 12px;
	--zk-icon-size-sm: 14px;
	--zk-icon-size-md: 16px;
	--zk-icon-size-lg: 20px;
	--zk-icon-size-xl: 24px;
	--zk-icon-size-xxl: 32px;
	--zk-icon-size-toolbar: 18px; <%-- window toolbar: 18px glyphs in 28px buttons --%>

	<%-- Marble: text levels. Primary = --zk-color-on-surface (.87); secondary for inactive tabs and status lines
	     (.70, above Marble's .60 on-surface-variant, which stays for placeholders); disabled = state-disabled-opacity (.38) --%>
	--zk-text-secondary-color: rgba(0, 0, 0, 0.70);

	<%-- Marble: one selection colour for chosen items in lists, trees and dropdowns: the brand primary at 12%,
	     as Marble's own nav items. Marble's default secondary-container is a muted grey-blue that does not follow
	     the brand. Opaque mix, so hover on a selected item does not stack. The grid's current-row yellow is a
	     different state (the record being edited) and stays. --%>
	--zk-selection-bg: color-mix(in srgb, var(--zk-color-primary) 12%, var(--zk-color-surface));
	--zk-selection-fg: var(--zk-color-on-surface);
	--zk-combobox-selected-bg: var(--zk-selection-bg);
	--zk-combobox-selected-fg: var(--zk-selection-fg);
	--zk-listbox-selected-bg: var(--zk-selection-bg);
	--zk-listbox-selected-fg: var(--zk-selection-fg);
	--zk-tree-selected-bg: var(--zk-selection-bg);
	--zk-tree-selected-fg: var(--zk-selection-fg);
	--zk-searchbox-selected-bg: var(--zk-selection-bg);
	--zk-searchbox-selected-fg: var(--zk-selection-fg);
	--zk-chosenbox-item-focus-bg: var(--zk-selection-bg);
	--zk-biglistbox-row-selected-bg: var(--zk-selection-bg);
	--zk-biglistbox-row-selected-fg: var(--zk-selection-fg);

	<%-- Marble: list item height, the same 32px as a grid row (compact density inside iDempiere screens) --%>
	--zk-list-item-height: 32px;

	<%-- Marble: font weight tokens; three text weights (regular, medium, semibold) plus light for icon glyphs --%>
	--zk-font-weight-light: 300;
	--zk-font-weight-regular: 400;
	--zk-font-weight-medium: 500;
	--zk-font-weight-semibold: 600;

	--zk-attachment-drag-border-color: #3fb900;
    --zk-frozen-background-color: white;

	--zk-adwindow-status-background-color: #f6fafe;
	--zk-adwindow-docstatus-error-color: red;
	--zk-adwindow-breadcrumb-background-color: #ffffff;
	--zk-adwindow-breadcrumb-border-color: #c5c5c5;
	--zk-adwindow-detailpane-grid-south-background-color: #ffffff;
	--zk-adwindow-sub-tab-border-color: #696969;
	--zk-adwindow-activity-card-border-color: #d0cdc8;
	--zk-adwindow-mobile-overflow-active-background-color: #ddd;

	--zk-appmenu-link-color: var(--zk-body-text-color);
	--zk-appmenu-link-hover-background-color: #e0f2ff;
	--zk-appmenu-link-hover-color: var(--zk-color-on-surface);
	--zk-appmenu-search-toggle-border-color: #ababab;
	--zk-appmenu-highlight-background-color: #ffff00;

	--zk-borderlayout-collapsed-hover-shadow-color: rgba(197,197,197,0.5);
	--zk-borderlayout-slide-shadow-color: #cfcfcf;
	--zk-borderlayout-collapsed-background-color: #e0f2ff;
	--zk-borderlayout-splitter-button-color: rgba(0,0,0,0.34);
	--zk-borderlayout-splitter-background-color: #f9fcff;

	--zk-button-os-hover-color: #ffffff;
	--zk-button-os-hover-background-color: var(--zk-color-primary-light);
	--zk-button-focus-border-color-local: black;
	--zk-button-sorttab-shadow-color: #bbb;
	--zk-button-sorttab-color: var(--zk-color-on-surface-variant);
	--zk-button-sorttab-border-color: #bbb;
	--zk-button-sorttab-text-shadow-color: #888;
	--zk-button-cancel-background-color: #f1f1f1;
	--zk-button-cancel-color: var(--zk-color-on-surface);
	--zk-button-cancel-hover-background-color: #e5e5e5;
	--zk-button-cancel-hover-color: var(--zk-color-on-surface);
	--zk-button-disabled-icon-color: var(--zk-body-text-color);
	--zk-button-ok-icon-color: white;

	--zk-desktop-header-background-color: #ffffff;
	--zk-desktop-header-border-color: #e2e8f0;
	--zk-desktop-header-hover-background-color: #f1f5f9;
	--zk-desktop-header-hover-color: var(--zk-color-on-surface);
	--zk-desktop-tab-toolbar-hover-background-color: #e2e8f0;
	--zk-desktop-tab-toolbar-hover-shadow-color: #cbd5e1;
	--zk-desktop-column-border-color: #e2e8f0;
	--zk-desktop-column-background-color: #f8fafc;
	--zk-desktop-toolbar-icon-color: var(--zk-color-on-surface-variant);

	--zk-drill-window-field-color: gray;

	--zk-field-editor-button-icon-color: var(--zk-body-text-color);
	--zk-field-editor-button-hover-icon-color: #fff;
	--zk-field-editor-chosenbox-focus-background-color: #ffffcc;
	--zk-field-editor-chosenbox-focus-border-color: var(--zk-color-primary);
	--zk-field-editor-grid-combobox-focus-button-border-color: #0000ff;
	--zk-field-editor-image-border-color: #c5c5c5;
	--zk-field-editor-html-border-color: #ececec;
	--zk-field-editor-html-hover-border-color: #a8a8a8;
	--zk-field-editor-mandatory-border-color: red;
	--zk-field-editor-mandatory-label-color: red;
	--zk-field-editor-action-hover-background-color: var(--zk-color-primary-light);
	--zk-field-editor-fullsize-image-border-color: #ccc;
	--zk-field-editor-fullsize-image-background-color: #e3f4f9;

	--zk-find-window-popup-background-color: #ffffff;
	--zk-find-window-popup-shadow-color: rgba(0,0,0,0.12);
	--zk-find-window-popup-mobile-shadow-color: rgba(0,0,0,0.15);
	--zk-find-window-menu-text-color: var(--zk-color-on-surface);
	--zk-find-window-transparent-color: transparent;
	--zk-find-window-item-hover-gradient-start-color: #f8f9fa;
	--zk-find-window-item-hover-gradient-end-color: #e9ecef;
	--zk-find-window-delete-hover-gradient-start-color: #fef2f2;
	--zk-find-window-delete-hover-gradient-end-color: #fecaca;
	--zk-find-window-item-active-background-color: #e9ecef;
	--zk-find-window-item-separator-border-color: #f1f3f4;
	--zk-find-window-delete-text-color: #e74c3c;
	--zk-find-window-delete-hover-text-color: #dc2626;
	--zk-find-window-separator-gradient-mid-color: #dee2e6;
	--zk-find-window-checkbox-checked-color: #007bff;

	--zk-font-icons-error-message-color: red;
	--zk-font-icons-exclamation-message-color: yellow;
	--zk-font-icons-info-message-color: blue;
	--zk-font-icons-question-message-color: green;

	--zk-form-busy-dialog-background-color: transparent;
	--zk-form-busy-dialog-box-background-color: transparent;
	--zk-form-busy-dialog-image-background-color: transparent;
	--zk-form-busy-dialog-label-color: var(--zk-color-on-surface);

	--zk-form-status-border-color: #9CBDFF;

	--zk-gadget-border-radius: 8px;
	--zk-gadget-box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.05), 0 1px 2px -1px rgba(0, 0, 0, 0.05);
	--zk-gadget-box-shadow-hover: 0 4px 6px -1px rgba(0, 0, 0, 0.07), 0 2px 4px -2px rgba(0, 0, 0, 0.05);
	--zk-gadget-dashboard-widget-border-color: #e2e8f0;
	--zk-gadget-panel-body-background-color: #ffffff;
	--zk-gadget-panel-header-background-color: #ffffff;
	--zk-gadget-panel-header-border-color: #f1f5f9;
	--zk-gadget-panel-header-text-color: var(--zk-color-on-surface);
	--zk-gadget-panel-icon-color: #94a3b8;
	--zk-gadget-panel-icon-hover-color: var(--zk-color-on-surface);
	--zk-gadget-panel-icon-hover-bg: #f1f5f9;
	--zk-gadget-recent-item-text-color: var(--zk-body-text-color);
	/* dashboard gadgets: gap between two gadgets, inner padding, header height */
	--zk-gadget-gutter: var(--zk-spacing-3);
	--zk-gadget-padding: var(--zk-spacing-2);
	--zk-gadget-header-height: 36px;
	/* one row height for list gadgets (Favorites, Recent Items, Views, Activities) */
	--zk-gadget-item-height: var(--zk-list-item-height);
	/* every other row of a plain list (global search menu results): a stripe instead of a row line */
	--zk-list-stripe-background-color: color-mix(in srgb, var(--zk-color-on-surface) 4%, transparent);
	/* start of a menu item link (icon) in the menu tree, Favorites and Recent Items */
	--zk-menu-item-indent: var(--zk-spacing-2);
	--zk-gadget-recent-item-hover-background-color: #f1f5f9;
	--zk-gadget-views-button-hover-text-color: var(--zk-color-on-surface);
	--zk-gadget-mandatory-process-background-color: #b91c1c;
	--zk-gadget-mandatory-process-text-color: white;
	--zk-gadget-performance-indicator-background-color: #f8fafc;
	--zk-gadget-performance-indicator-border-color: #e2e8f0;
	--zk-gadget-performance-title-background-color: #f1f5f9;
	--zk-gadget-favorite-button-border-color: #cbd5e1;
	--zk-gadget-help-popup-background-color: #1e293b;
	--zk-gadget-help-popup-text-color: white;

	<%-- Marble: neutral grid header (Marble's surface-container is blue-tinted and competed with the yellow selected row) --%>
	--zk-grid-header-background-color: #f4f5f7;
	--zk-grid-header-border-color: var(--zk-color-outline-variant);
	--zk-grid-row-divider-color: rgba(0, 0, 0, 0.08);
	--zk-grid-row-indicator-color: var(--zk-body-text-color);
	--zk-grid-highlight-background-color: #ffffcc;
	--zk-grid-transparent-color: transparent;
	--zk-grid-body-background-color: #fff;
	--zk-grid-content-text-color: var(--zk-body-text-color);
	--zk-grid-content-hover-text-color: var(--zk-color-on-surface);
	--zk-grid-sort-active-background-color: #c7e8ff;
	--zk-grid-row-cell-border-color: #cfcfcf;

	--zk-group-row-background-color: #f9f9f9;
	--zk-group-header-text-color: #5687a8;
	--zk-group-inner-background-color: #fff;
	--zk-group-list-header-border-color: rgb(207, 207, 207);

	--zk-help-window-title-color: #ff0000;
	--zk-help-window-tabs-color: #0000cc;
	--zk-help-window-content-border-color: #ddd;
	--zk-help-window-tab-header-background-color: #e6e6fa;
	--zk-help-window-tab-name-color: #000066;
	--zk-help-window-fields-color: #6600cc;
	--zk-help-window-content-link-color: #3465a4;
	--zk-help-window-left-link-color: var(--zk-color-on-surface);
	--zk-help-window-row-hover-background-color: #eee;

	--zk-info-window-panel-background-color: #f4f4f4;

	--zk-input-element-attachment-border-color: #dcdcdc;
	--zk-input-element-attachment-background-color: #f5f5f5;
	--zk-input-element-combobox-disabled-color: var(--zk-color-on-surface-variant);
	--zk-input-element-combobox-text-disabled-background-color: #eceae4;
	--zk-input-element-focus-background-color: #ffffcc;
	--zk-input-element-readonly-background-color: #f0f0f0;
	--zk-input-element-disabled-color: var(--zk-color-on-surface);
	--zk-input-element-border-color: #ececec;
	--zk-input-element-datebox-button-color: var(--zk-body-text-color);
	--zk-input-element-hover-background-color: var(--zk-color-primary-light);
	--zk-input-element-hover-icon-color: #fff;
	--zk-input-element-checkbox-focus-border-color: #006af9;
	--zk-input-element-checkbox-focus-color: #ffff08;
	--zk-input-element-label-color: var(--zk-body-text-color);

	--zk-login-window-background-color: #c7e8ff;
	--zk-login-box-background-color: white;
	--zk-login-header-text-color: var(--zk-color-on-surface);
	--zk-login-label-color: var(--zk-color-on-surface);
	--zk-login-side-panel-background-color: #ffffff;

	--zk-menu-tree-disabled-color: #c5cacb;
	--zk-menu-tree-disabled-border-color: #d0def0;

	--zk-parameter-process-bottom-border-color: rgba(0, 0, 0, 0.2);
	--zk-parameter-process-placeholder-color: white;

	--zk-setup-wizard-finished-background-color: #90ee90;
	--zk-setup-wizard-skipped-background-color: #00ff00;
	--zk-setup-wizard-delayed-background-color: #0080ff;
	--zk-setup-wizard-in-progress-background-color: #ffff33;
	--zk-setup-wizard-pending-background-color: #ffff00;
	--zk-setup-wizard-progress-border-color: #cfcfcf;

	--zk-toolbar-popup-window-border-color: #c5c5c5;
	--zk-toolbar-popup-arrow-shadow-color: rgba(0, 0, 0, 0.2);
	--zk-toolbar-popup-arrow-background-color: #ffffff;
	--zk-toolbar-popup-arrow-side-border-color: transparent;
    
	--zk-toolbar-depressed-border-color: #9cbdff;
	--zk-toolbar-depressed-background-color: #c4dcfb;
	--zk-toolbar-button-text-color: var(--zk-body-text-color);
	--zk-toolbar-button-focus-text-color: #FFFFFF;
	--zk-toolbar-button-focus-background-color: var(--zk-color-primary);

	--zk-tree-cell-text-color: var(--zk-body-text-color);
	--zk-tree-moveitem-inset-border-shadow-color: #efefef;
	--zk-tree-moveitem-inset-shadow-color: #9f9f9f;
	
	--zk-window-modal-background-color: white;
	--zk-window-transparent-color: transparent;
	--zk-window-header-color: var(--zk-color-on-surface);
	--zk-window-embedded-header-color: #fff;
	--zk-window-dialog-footer-background-color: #f7faff;
	--zk-window-dialog-footer-shadow-color: #ffffff;
	--zk-window-quickform-readonly-color: var(--zk-color-on-surface);
	--zk-window-quickform-current-row-border-color: #6f97d2;

	--zk-text-color-light: var(--zk-color-on-surface-variant);
}

html,body {
	margin: 0;
	padding: 0;
	height: 100%;
	width: 100%;
	background-color: var(--zk-body-background-color);
	color: var(--zk-body-text-color);
	font-family: var(--zk-base-content-font-family);
	overflow: hidden;
}

.z-html p{
	margin:0px;
}

.z-initing {
    background-image: url(${c:encodeURL('~./theme/marble/images/zssosepowered.png')}) !important;
}

[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
	font-family: var(--zk-base-content-font-family);
}
<%-- Marble: one text size for all ZK components, from Marble's type scale. The screen-width tiers inherited
     from iceblue_c (11/12/13/14px by max-device-width, i.e. by monitor, not window) are dropped: users who
     want larger text use browser zoom (WCAG 1.4.4). --%>
:root {
	--zk-font-size: var(--zk-base-font-size);
}
<%-- :where() gives this base rule zero specificity: it still overrides Marble's component sizes (those sit in
     the zk-components cascade layer, below unlayered rules), while every more specific rule that sets a
     type-scale token (titles, secondary text, badges) applies without !important or specificity tricks --%>
:where([class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"])) {
	font-size: var(--zk-font-size);
}

<%-- Mobile/Tablet --%>
.tablet-scrolling {
	-webkit-overflow-scrolling: touch;
}
<%-- default font size for mobile --%>
.mobile [class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
    font-size: var(--zk-mobile-font-size);
}
<%-- the not=xyz is needed to get this selected over standard zk rule --%>
.mobile [class*="z-icon-"]:not([class*="xyz"]), .mobile [class*="z-group-icon-"] {
    font-size: var(--zk-mobile-font-size);
}

<%-- vbox fix for firefox and ie --%>
table.z-vbox > tbody > tr > td > table {
	width: 100%;	
}

<%-- decorate file drop area --%>
.attachment-drag-entered {
    border: 5px dashed var(--zk-attachment-drag-border-color) !important;
}

<c:include page="fragment/login.css.dsp" />

<c:include page="fragment/desktop.css.dsp" />

<c:include page="fragment/application-menu.css.dsp" />

<c:include page="fragment/gadget.css.dsp" />

<c:include page="fragment/toolbar.css.dsp" />

<c:include page="fragment/button.css.dsp" />

<c:include page="fragment/adwindow.css.dsp" />
			
<c:include page="fragment/grid.css.dsp" />

<c:include page="fragment/input-element.css.dsp" />

<c:include page="fragment/tree.css.dsp" /> 

<c:include page="fragment/field-editor.css.dsp" />

<c:include page="fragment/group.css.dsp" />

<c:include page="fragment/tab.css.dsp" />

<c:include page="fragment/menu-tree.css.dsp" />

<c:include page="fragment/info-window.css.dsp" />

<c:include page="fragment/window.css.dsp" />

<c:include page="fragment/form.css.dsp" />

<c:include page="fragment/toolbar-popup.css.dsp" />	

<c:include page="fragment/setup-wizard.css.dsp" />

<c:include page="fragment/about.css.dsp" />

<c:include page="fragment/tab-editor.css.dsp" />

<c:include page="fragment/find-window.css.dsp" />

<c:include page="fragment/help-window.css.dsp" />

<c:include page="fragment/drill-window.css.dsp" />

<c:include page="fragment/borderlayout.css.dsp" />

<c:include page="fragment/parameter-process.css.dsp" />

<c:include page="fragment/window-size.css.dsp" />

<c:include page="fragment/window-density.css.dsp" />

<c:include page="fragment/typography-spacing.css.dsp" />

<c:include page="fragment/font-icons.css.dsp" />

<c:include page="fragment/keikai.css.dsp" />

<c:if test="${u:isThemeHasCustomCSSFragment()}">
    <c:include page="fragment/custom.css.dsp" />
</c:if>
