<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- Marble: typography and spacing consistency (UX audit 2026-12-03).
     Sizes follow Marble's type scale: body text --zk-font-size (body-medium, 13px), titles title-small (14px).
     The base size rule in theme.css.dsp has zero specificity (:where), so these rules apply as written. --%>
:root {
	<%-- titles one step above body text (title-small): hierarchy by size and weight, not by weight alone --%>
	--zk-title-font-size: var(--zk-typescale-title-small-size);
	--zk-title-font-weight: var(--zk-font-weight-semibold);
	<%-- one left gutter for window chrome: tab title, status line, detail area --%>
	--zk-window-gutter: 8px;
}

<%-- Titles one step up: window tab title (the whole breadcrumb line, so parent links and separator match)
     and dialog captions. Dashboard and side panel titles stay at body size (many on one screen; a bigger
     size made them louder than the content) and are set apart by weight only. --%>
.desktop-tabpanel .adwindow-breadcrumb-paths :is(.z-label, .z-a),
.z-window:is(.z-window-modal, .z-window-highlighted, .z-window-overlapped, .z-window-popup) > .z-window-header {
	font-size: var(--zk-title-font-size);
}
.desktop-tabpanel .adwindow-breadcrumb-paths .adwindow-breadcrumb-current,
.dashboard-widget .z-panel-head .z-caption-content,
.z-window:is(.z-window-modal, .z-window-highlighted, .z-window-overlapped, .z-window-popup) > .z-window-header {
	font-weight: var(--zk-title-font-weight);
}

<%-- One gutter: the tab title (was 5px), the status line (was 0px) and the detail area (was 16px) --%>
.desktop-tabpanel .adwindow-breadcrumb {
	padding-left: var(--zk-window-gutter);
}
.desktop-tabpanel .adwindow-status {
	padding-left: var(--zk-window-gutter);
	padding-right: var(--zk-window-gutter);
	<%-- system status reads as secondary information, not as content --%>
	color: var(--zk-color-on-surface-variant);
}
.desktop-tabpanel .adwindow-detailpane-tabpanel {
	padding: var(--zk-window-gutter);
}

<%-- Form checkboxes line up with the input edge of their column (the box sat about 10px to the right) --%>
.grid-layout .z-checkbox > .z-checkbox-mold {
	margin-left: 1px;
}


<%-- Grid display cells: read-only, not disabled. Checkbox values stay fully legible (Marble fades disabled
     controls to 38%); checked uses the primary color like the form. Truly read-only form fields keep the
     disabled look. --%>
.adtab-grid .z-checkbox-disabled > .z-checkbox-mold {
	opacity: 1;
}
<%-- empty read-only checkboxes carry no information: quiet border (UX agenda W2) --%>
.adtab-grid .z-checkbox-disabled.z-checkbox-off > .z-checkbox-mold {
	border-color: rgba(0, 0, 0, var(--zk-state-disabled-opacity));
}
<%-- checked read-only values are quiet: a secondary-text tick in the outline box, no brand fill, so a grid of
     Yes values does not turn blue. The brand fill stays for checkboxes that can be clicked (the row being
     edited, forms). The tick is Marble's own image, used as a mask so it takes the text color. --%>
.adtab-grid .z-checkbox-disabled.z-checkbox-on > .z-checkbox-mold {
	background-color: transparent;
	border-color: var(--zk-color-outline);
}
.adtab-grid .z-checkbox-disabled.z-checkbox-on > .z-checkbox-mold::after {
	background: var(--zk-text-secondary-color);
	-webkit-mask: url(${c:encodeURL('~./zul/img/marble/checkbox-check.svg')}) center / contain no-repeat;
	mask: url(${c:encodeURL('~./zul/img/marble/checkbox-check.svg')}) center / contain no-repeat;
}

<%-- UX agenda (Linear IDW-18): grid and window readability --%>
<%-- T5: column headers separate from data by weight --%>
.z-column-content, .z-listheader-content {
	font-weight: var(--zk-font-weight-semibold);
}
<%-- C5: a faint divider to follow a row across wide grids; inset shadow keeps the 32px row height --%>
.adtab-grid tr.z-row > td.z-cell {
	box-shadow: inset 0 -1px 0 var(--zk-grid-row-divider-color);
}
<%-- T6: digits line up in grids, lists and number/date inputs --%>
.z-grid .z-cell, .z-listcell,
.z-decimalbox, .z-intbox, .z-longbox, .z-numberbox-input, .z-datebox-input {
	font-variant-numeric: tabular-nums;
}
<%-- C3 / W4: secondary text level for inactive tabs and status lines --%>
.z-tab:not(.z-tab-selected) .z-tab-text,
.desktop-tabpanel .adwindow-status,
.desktop-header-usersub {
	color: var(--zk-text-secondary-color);
}
<%-- W3: separators between toolbar groups (edit | data | related and output | navigation | tools). Anchored on the
     icon class, which does not depend on the language; a group whose first button is hidden for the role simply
     shows no separator. Only direct toolbar children, so the overflow popup is not affected. The line is ::after,
     because Marble draws the button's hover/focus state layer in ::before. The Label group gets its own line unless
     the print format editor button (hidden by ZK with an inline display:none) is shown before it. --%>
.adwindow-toolbar .z-toolbar-content > a.toolbar-button:is(:has(.z-icon-Attachment), :has(.z-icon-Parent), :has(.z-icon-th-list), :not(:has(.z-icon-th-list):not([style*="display:none"]) + *):has(.z-icon-Label)) {
	position: relative;
	margin-left: 13px;
}
.adwindow-toolbar .z-toolbar-content > a.toolbar-button:is(:has(.z-icon-Attachment), :has(.z-icon-Parent), :has(.z-icon-th-list), :not(:has(.z-icon-th-list):not([style*="display:none"]) + *):has(.z-icon-Label))::after {
	content: '';
	position: absolute;
	left: -7px;
	top: 6px;
	bottom: 6px;
	width: 1px;
	background-color: var(--zk-color-outline-variant);
}
