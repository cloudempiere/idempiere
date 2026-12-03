<%-- Marble: typography and spacing consistency (UX audit 2026-12-03).
     Sizes follow Marble's type scale: body text --zk-font-size (body-medium, 13px), titles title-small (14px).
     The base size rule in theme.css.dsp ([class*="z-"]:not(...):not(...)) has specificity 0,3,0, so the size
     rules below use at least 0,3,0; this fragment is included after it, so equal specificity wins. --%>
:root {
	<%-- titles one step above body text (title-small): hierarchy by size and weight, not by weight alone --%>
	--zk-title-font-size: var(--zk-typescale-title-small-size);
	--zk-title-font-weight: 600;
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
.adtab-grid .z-checkbox-disabled.z-checkbox-off > .z-checkbox-mold {
	border-color: var(--zk-color-on-surface-variant);
}
.adtab-grid .z-checkbox-disabled.z-checkbox-on > .z-checkbox-mold {
	background-color: var(--zk-color-primary);
	border-color: transparent;
}
