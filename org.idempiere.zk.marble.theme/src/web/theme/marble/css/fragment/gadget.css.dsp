<%-- z-panel customization --%>
.z-panel-noborder {
	border: none !important;
}
.z-panelchildren {
	border: none;
	height: 100%;
}
.z-panel-head {
	padding: 0;
	border: none;
	background: var(--zk-gadget-panel-header-background-color, #ffffff);
}
.z-panel-head .z-panel-header {
	margin: 0;
	padding: var(--zk-spacing-2) var(--zk-spacing-3);
	background: var(--zk-gadget-panel-header-background-color, #ffffff);
	border-bottom: 1px solid var(--zk-gadget-panel-header-border-color, #f1f5f9);
}
.z-caption {
	display: flex;
	align-items: center;
	width: 100%;
}
.z-caption .z-caption-content {
	cursor: move;
	padding: 0px;
	font-size: var(--zk-typescale-body-medium-size);
	font-weight: var(--zk-font-weight-semibold);
	color: var(--zk-gadget-panel-header-text-color, #1e293b);
	letter-spacing: 0.01em;
}
.dashboard-widget .z-caption-content {
	flex: 1 1 auto;
	min-width: 0;
}
.dashboard-widget .z-panel-icons {
	margin-left: auto;
	flex-shrink: 0;
}
.z-panel-icon {
	font-size: var(--zk-icon-size-xs) !important;
	color: var(--zk-gadget-panel-icon-color, #94a3b8) !important;
	margin: 0 0 0 var(--zk-spacing-1) !important;
	line-height: 1 !important;
	border: 0px !important;
	border-radius: var(--zk-shape-corner-extra-small) !important;
	padding: var(--zk-spacing-1) var(--zk-spacing-2) !important;
	display: inline-flex !important;
	align-items: center !important;
	justify-content: center !important;
	transition: background-color 0.15s ease, color 0.15s ease;
}
.z-panel-icon:hover {
	color: var(--zk-gadget-panel-icon-hover-color, #1e293b) !important;
	background-color: var(--zk-gadget-panel-icon-hover-bg, #f1f5f9) !important;
}

<%-- dashboard widget --%>
.dashboard-layout {
	width: 100%;
	height: 100%;
	position: relative;
}

.dashboard-column {
	padding: 2px var(--zk-spacing-1);
}

.dashboard-widget.z-panel {
	display: flex; 
	flex-direction: column; 
	justify-content: stretch;
	background: var(--zk-gadget-panel-body-background-color, #ffffff);
	border: 1px solid var(--zk-gadget-dashboard-widget-border-color, #e2e8f0);
	border-radius: var(--zk-gadget-border-radius, 8px);
	box-shadow: var(--zk-gadget-box-shadow, 0 1px 3px 0 rgba(0, 0, 0, 0.05));
	transition: box-shadow 0.2s ease, border-color 0.2s ease;
	overflow: hidden;
}
.dashboard-widget.z-panel:hover {
	box-shadow: var(--zk-gadget-box-shadow-hover, 0 4px 6px -1px rgba(0, 0, 0, 0.07));
}
.dashboard-widget > .z-panel-body {
	flex-grow: 1;
	background: var(--zk-gadget-panel-body-background-color, #ffffff);
}
.dashboard-widget .z-panelchildren {
	background: var(--zk-gadget-panel-body-background-color, #ffffff);
}
<%-- Marble: half the gutter as margin on every side gives an equal gutter (12px) between columns and rows
     (was 4px top / 8px bottom / auto sides plus 5px cell padding and 5px hlayout spacing: 22px vs 10px) --%>
.dashboard-widget {
	margin: calc(var(--zk-gadget-gutter) / 2);
	position: relative;
	width: calc(100% - var(--zk-gadget-gutter));
	height: calc(100% - var(--zk-gadget-gutter));
}
.dashboard-widget-max {
	margin: 0;
	width: 100%;
	height: 100%;
	border-radius: 0 !important;
	box-shadow: none !important;
}
.dashboard-widget.dashboard-widget-max > .z-panel-body > .z-panelchildren {
	overflow: auto;
}

<%-- side panel (left / right) overrides --%>
.desktop-left-column .dashboard-widget.z-panel:not(.dashboard-widget-max),
.desktop-right-column .dashboard-widget.z-panel:not(.dashboard-widget-max) {
	box-shadow: none;
	border-radius: var(--zk-shape-card);
	margin: 2px auto calc(var(--zk-gadget-gutter) / 2) auto;
	width: calc(100% - var(--zk-spacing-2));
}

<%-- favourites gadget --%>
.favourites-box {
	width: 100%;
	margin: auto;
	padding: 1px 0px 1px 0px;
}

.favourites-box .z-vbox {
	width: 100%;
}

.favourites-box .z-hbox {
	padding: 0 var(--zk-spacing-1);
	width: 100%; 
}

.favourites-box .z-toolbar-start {
	float: right;
}
.favourites-box .trash-font-icon {
	font-family: var(--zk-icon-font-family);
	font-size: var(--zk-icon-size-lg);
}
.fav-new-btn img {
	height: var(--zk-icon-size-md);
	width: var(--zk-icon-size-md);
}

<%-- recent items gadget --%>
.recentitems-box {
	width: 100%;
	margin: auto;
	padding: 1px 0px 1px 0px;
}

.recentitems-box .z-panelchildren {
	padding: 0px;
}

.recentitems-box .menu-href [class^="z-icon-"] {
	font-size: var(--zk-icon-size-xs) !important;
	color: var(--zk-gadget-recent-item-text-color);
}

.recentitems-box A {
	display: block;
	/* + 1px: the tree cell padding, so the icons line up with Favorites */
	padding: 0 var(--zk-spacing-3) 0 calc(var(--zk-menu-item-indent) + 1px);
	/* one row per item, as tall as a grid or dropdown row */
	line-height: var(--zk-list-item-height);
	color: var(--zk-gadget-recent-item-text-color) !important;
}
.recentitems-box A.menu-href:hover {
	background: var(--zk-gadget-recent-item-hover-background-color);
	text-decoration: none !important;
}

.recentitems-box .z-toolbar-start {
	float: right;
}
.recentitems-box A.trash-toolbarbutton {
	display: inline-block;
	padding: 2px var(--zk-spacing-3);
	border: none;
}
.recentitems-box .z-toolbar .z-toolbar-content {
	display: inline-flex;
	align-items: center;
}
.recentitems-box .trash-font-icon {
	font-family: var(--zk-icon-font-family);
	font-size: var(--zk-icon-size-xs);
}

<%-- embedded report content --%>
.dashboard-report-iframe {
	min-height:300px; 
	border: 1px solid var(--zk-gadget-dashboard-widget-border-color); 
	margin:auto;
	width: 99%;
}
.dashboard-report-toolbar .z-toolbar-content {
	display: block;
}
.dashboard-report-toolbar .rowcount-label {
	float: right;
	padding: var(--zk-spacing-1);
}
.fill-mandatory-process-para-wrapper {
    padding: var(--zk-spacing-3);
    display: flex;
    flex-direction: column;
    max-width: 500px;
}

.fill-mandatory-process-para-text {
	background: var(--zk-gadget-mandatory-process-background-color);
	color: var(--zk-gadget-mandatory-process-text-color);
    padding: var(--zk-spacing-3);
    border-radius: var(--zk-shape-corner-extra-small);
    opacity: 90%;
}

<%-- views gadget --%>	
.views-box {
	width: 100%;
	margin: auto;
	padding: 2px 0px 2px 0px;
}
.views-box .z-vbox {
	width: 100%;
}
.views-box .z-toolbarbutton {
	width: 100%;
	padding: var(--zk-spacing-1) var(--zk-spacing-3);
	line-height: var(--zk-spacing-6);
}
.views-box .z-toolbarbutton:hover {
	background: var(--zk-gadget-recent-item-hover-background-color);
	color: var(--zk-gadget-views-button-hover-text-color);
}
.views-box .link img {
	height: var(--zk-icon-size-md);
	width: var(--zk-icon-size-md);
}
.views-box .z-toolbarbutton [class^="z-icon"] {
	text-align: center;
}
.views-box .z-toolbarbutton [class^="z-icon"]:before {
	width: var(--zk-icon-size-md);
	display: inline-block;
}
.views-box .z-toolbarbutton .z-toolbarbutton-content {
	justify-content: left;
}

<%-- activities gadget --%>
.activities-box {
	width: 100%;
	margin: auto;
	padding: 0 var(--zk-spacing-3);
	cursor: pointer;
}
.activities-box .z-vbox {
	width: 100%;
}
.activities-box .z-button {
	text-align: left;
}

<%-- performance indicator --%>
.performance-indicator {
	margin: auto;
	position: relative; 
}
.performance-indicator img {
	display: block; 
	margin: 0px;
}
.window-view-pi .performance-indicator img {
}
.performance-indicator-box {
	background-color: var(--zk-gadget-performance-indicator-background-color); 
	border: 1px solid var(--zk-gadget-performance-indicator-border-color); 
	border-radius: var(--zk-shape-corner-extra-small); 
	cursor: pointer;
}
.performance-indicator-title {
	text-align: center; 
	background-color: var(--zk-gadget-performance-title-background-color); 
	border: 1px solid var(--zk-gadget-performance-title-background-color);
	padding-top: var(--zk-spacing-1); 
	padding-bottom: var(--zk-spacing-1);
	min-height: var(--zk-spacing-12);
	width: 100%;
	display: flex;  
	justify-content: center;
	align-items: center;
}
.performance-indicator-title,
.performance-indicator-title .z-label {
	white-space: normal;
	overflow-wrap: anywhere;
}
.performance-panel .z-grid {
	border: none;
	margin:0px; 
	padding:0px; 
	position: relative;
	width: 100%;
}
.gauge-indicator-title {
	text-align: center;
	padding-top: 1px; 
	padding-bottom: 1px;
	line-height:12px;
}
.performance-gadget {
	display: flex;
 	justify-content: center;
 	align-items: center;
	cursor: pointer;
}
.performance-gadget > .z-div {
	width: 100%;	
}

@media screen and (min-width: 768px) {
	.dashboard-row .chart-gadget {
		max-height: 300px; 
	}
}

@media screen and (max-width: 767px) {
	.dashboard-row .chart-gadget {
		max-height: 150px; 
	}
}

<%-- chart gadget --%>
.dashboard-widget.dashboard-widget-max .chart-gadget {
	height: 100% !important; 
}
.chart-gadget {
	text-align: center !important;
}

<%-- status line gadget --%>
.statusline-wrapper {
	height: 100%;
}
.statusline-gadget {
	display: flex;
	flex-direction: column;
 	justify-content: center;
 	align-items: center;
 	height: 100%;
 	padding: var(--zk-spacing-2) 0;
}

<%-- help gadget --%>
.help-content
{
	padding: var(--zk-spacing-1);
	font-size: var(--zk-typescale-body-small-size);
	font-weight: var(--zk-font-weight-regular);
	line-height: 1.3em;
}
.help-content p {
	margin-bottom: var(--zk-spacing-2);
}
.mobile .help-content
{
	font-size: var(--zk-typescale-body-large-size);
}

<%-- User Favorite Dashboard Panel Start --%>
.fav-tree-panel .z-panelchildren {
  padding: 0px;
	color: var(--zk-gadget-recent-item-text-color) !important;
}
.fav-tree-panel .z-treerow .z-treecell {
  border-top: 0px;
}
.fav-toolbar-div {
  position: relative;
  width: 100%;
}
.fav-tree-btn {
  margin-left: var(--zk-spacing-1) !important;
  padding: var(--zk-spacing-1) var(--zk-spacing-4);
	border: 1px solid var(--zk-gadget-favorite-button-border-color);
}
.fav-folder-textbox {
  width: 100%;
}
.fav-expand-mode {
  transform: rotate(180deg);
}
.fav-mobile-ctx-menu {
  margin: 0 var(--zk-spacing-1);
  padding: 0 var(--zk-spacing-1);
  vertical-align: middle;
}
<%-- favourites new button --%>
.new-toolbarbutton.z-toolbarbutton {
	padding: 2px var(--zk-spacing-1);
}

<%-- help icon and popup for gadget --%>
.dashboard-content-help-icon {
	padding: var(--zk-spacing-1);
	cursor: default;
	visibility: hidden;
}
.z-caption:hover .dashboard-content-help-icon {
	visibility: visible;
}
.dashboard-content-help-popup {
	display: none;
}
.dashboard-content-help-icon:hover ~ .dashboard-content-help-popup {
	display: inline-flex;
	background: var(--zk-gadget-help-popup-background-color);
	color: var(--zk-gadget-help-popup-text-color);
	border-radius: var(--zk-shape-corner-extra-small);
	padding: var(--zk-spacing-1) var(--zk-spacing-2);
    position: fixed;
    z-index: 1800;
    max-width: 300px;
}
.dashboard-content-help .z-popup-content {
	background: var(--zk-gadget-help-popup-background-color);
	color: var(--zk-gadget-help-popup-text-color);
	border-radius: var(--zk-shape-corner-extra-small);
}

.dashboard-widget .z-row-inner {
	border-top: none;
}

<%-- Marble: grid cells are nowrap + overflow hidden, which cut dashboard gadget text; wrap it like iceblue_c --%>
.dashboard-widget .z-row-inner,
.dashboard-widget .z-row-content,
.dashboard-widget .z-row-content .z-label {
	white-space: normal;
	overflow-wrap: anywhere;
}

<%-- Marble: tighter dashboard gadgets (Marble panel defaults: body 16px 16px 24px, header min-height 48px) --%>
.dashboard-widget > .z-panel-body > .z-panelchildren {
	padding: var(--zk-gadget-padding) var(--zk-gadget-padding) var(--zk-spacing-3);
}
.dashboard-widget .z-panel-header {
	padding: var(--zk-spacing-1) var(--zk-spacing-2) var(--zk-spacing-1) var(--zk-spacing-3);
	min-height: var(--zk-gadget-header-height);
}
.dashboard-widget .z-row-content {
	padding: 1px 2px;
}
.dashboard-widget .activities-box {
	padding: 0 var(--zk-spacing-1);
}
<%-- Views: Marble centers toolbar button content; list the links left-aligned --%>
.views-box .z-toolbarbutton,
.views-box .z-toolbarbutton-content {
	justify-content: flex-start;
}
.views-box .z-toolbarbutton {
	width: 100%;
	padding-left: var(--zk-spacing-1);
	padding-right: var(--zk-spacing-1);
}
<%-- Favorites: only the first tree spacer (slot of the folder toggle) is reduced, folder nesting keeps its indent --%>
.fav-tree-panel .z-treecell-content > .z-tree-spacer:first-child {
	width: var(--zk-spacing-1);
}
<%-- Marble: the caption is a flex row, so the fixed help popup (no offsets) sat over the title; drop it below the header --%>
.dashboard-widget .dashboard-content-help-icon:hover ~ .dashboard-content-help-popup {
	align-self: flex-start;
	margin-top: var(--zk-gadget-header-height);
	font-size: var(--zk-typescale-body-small-size);
	font-weight: var(--zk-font-weight-regular);
}
.dashboard-widget .dashboard-content-help-icon {
	padding: 2px;
}
.dashboard-widget .dashboard-content-help-icon .z-icon-Help {
	font-size: var(--zk-icon-size-sm);
	color: var(--zk-color-on-surface-variant);
}
<%-- Marble: gadget toolbars (Recent Items, Calendar) had 13px + 16px side padding --%>
.dashboard-widget .z-toolbar {
	padding: var(--zk-spacing-1) var(--zk-spacing-1) 0;
}
.dashboard-widget .z-toolbar-content {
	padding: 0px;
}
<%-- Calendar gadget: ~24px day columns; smaller weekday headers so Mon/Tue/Wed do not run together --%>
.dashboard-widget .z-calendars-month-header th.z-calendars-day-of-week {
	font-size: var(--zk-typescale-label-small-size);
	overflow: hidden;
	text-overflow: clip;
	padding-left: 0px;
	padding-right: 0px;
	text-align: center;
}
<%-- Calendar gadget toolbar: buttons on the first row, "<- date range ->" on the second; the -3px margin made it overflow --%>
.dashboard-widget .calendar-toolbar {
	margin: 0px;
	padding: 0 0 var(--zk-spacing-2);
}
.dashboard-widget .calendar-toolbar .float-left {
	float: none;
	width: 100%;
}
.dashboard-widget .calendar-toolbar .z-hlayout {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: var(--zk-spacing-1);
	width: 100%;
}
.dashboard-widget .calendar-toolbar .z-hlayout-inner {
	padding: 0px;
}
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3),
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3) > .z-div {
	display: contents;
}
.dashboard-widget .calendar-toolbar .z-hlayout::after {
	content: '';
	flex-basis: 100%;
	order: 4;
}
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3) > .z-div > :nth-child(1) { order: 1; }
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3) > .z-div > :nth-child(4) { order: 2; }
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3) > .z-div > :nth-child(5) { order: 3; }
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(1) { order: 5; }
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(3) > .z-div > .z-label {
	order: 6;
	flex: 1 1 0px;
	min-width: 0px;
	text-align: center;
	white-space: normal;
	font-size: var(--zk-typescale-label-small-size);
	color: var(--zk-color-on-surface-variant);
}
.dashboard-widget .calendar-toolbar .z-hlayout-inner:nth-child(2) { order: 7; }
.dashboard-widget .calendar-toolbar .z-separator {
	display: none;
}
.dashboard-widget .calendar-toolbar .z-button.btn-small {
	padding: 0 var(--zk-spacing-2);
	min-height: 0px;
	height: var(--zk-spacing-6);
	font-size: var(--zk-typescale-label-medium-size);
}
.dashboard-widget .calendar-toolbar .arrows .text {
	padding: 2px;
}
<%-- Days outside the month: muted text instead of a filled gray badge (today keeps its badge) --%>
.dashboard-widget .z-calendars-month-date-off .z-calendars-month-date-cnt {
	background: transparent;
	color: var(--zk-color-on-surface-variant);
	opacity: 0.6;
}

<%-- Marble: one text style in the Activities and Views gadgets. Views links had Marble's medium weight,
     Activities labels a hard-coded black from Java (counts above zero stay red) --%>
.dashboard-widget .views-box .z-toolbarbutton,
.dashboard-widget .views-box .z-toolbarbutton-content {
	font-weight: var(--zk-font-weight-regular);
}
.dashboard-widget .activities-box .z-label[style*="color:#000000"] {
	color: var(--zk-body-text-color) !important;
}
<%-- Marble: calendar add-on text on the Marble roles (it ships its own black / gray) --%>
.dashboard-widget .z-calendars-month-date-cnt {
	color: var(--zk-color-on-surface);
}
.dashboard-widget .z-calendars-month-header th.z-calendars-day-of-week {
	color: var(--zk-color-on-surface-variant);
}
<%-- Marble: Views gadget as a compact link list: 24px rows (spacing-6), no layout spacing, long names wrap
     instead of overflowing the gadget (horizontal scrollbar) --%>
<%-- the 5px spacing is an inline style written by the vlayout --%>
.dashboard-widget .views-box .z-vlayout-inner {
	padding-bottom: 0px !important;
}
.dashboard-widget .views-box .z-toolbarbutton {
	box-sizing: border-box;
	width: 100%;
	min-height: var(--zk-spacing-6);
	height: auto;
	padding: 2px var(--zk-spacing-1);
	white-space: normal;
}
.dashboard-widget .views-box .z-toolbarbutton-content {
	min-width: 0px;
	white-space: normal;
	text-align: left;
	line-height: var(--zk-spacing-5);
	flex: 0 1 auto;
}
.dashboard-widget .views-box .z-toolbarbutton-content > [class*="z-icon-"] {
	flex: 0 0 auto;
}
<%-- the gutter comes from the gadget margin only (the hlayout writes padding-right:5px inline on each cell) --%>
.dashboard-row > .z-hlayout-inner {
	padding: 0px !important;
}
