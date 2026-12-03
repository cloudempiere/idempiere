<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- breadcrumb --%>
.breadcrumb-toolbar-button, .z-toolbarbutton[disabled] .z-toolbarbutton-content
{
	background-color: transparent;
}
 
.adwindow-form.z-grid > .z-grid-body {
	overflow: visible !important;
}

<%-- main vlayout of AD window --%>
.adwindow-layout {
	position:absolute; 
	border: none;
	width: 100%;
	height: 100%;
}

.adwindow-layout .z-center {
	border: none;
}

<%-- toolbar, breadcrumb and status bar --%>
.adwindow-north {
	min-height: 56px;
	width: 100%;
	padding: 0px;
	margin: 0px;
	border: none;
}

<%-- north status bar --%>
.adwindow-status {
	min-height: 22px;
	padding-top: 3px;
	background-color: var(--zk-adwindow-status-background-color);
}

<%-- record info text, east of status bar --%>
.adwindow-status-docinfo {
	display: inline-block;
	position: absolute;
	right: 4px;
	max-width: 90%;
}

.docstatus-error .z-label {
	color: var(--zk-adwindow-docstatus-error-color);
}

<%-- status text, west of status bar --%>
.adwindow-status-docstatus {
	display: inline-block;
	float: left;
	padding-left: 4px;
}

.adwindow-toolbar.mobile {
	position: relative;
	overflow: hidden;
}

.adwindow-breadcrumb {
	min-height: 32px;
	background-color: var(--zk-adwindow-breadcrumb-background-color);
	padding: 0px;
	padding-left: 5px;
	border-bottom: 1px solid var(--zk-adwindow-breadcrumb-border-color) !important;
	display: flex;
	align-items: center;
	flex-wrap: wrap;
	justify-content: space-between;
}
.adwindow-breadcrumb-paths {
	display: inline-block;
	padding: 4px 0px;
}
.adwindow-breadcrumb-toolbar {
	display: inline-block; 
	text-align: right;
}
.adwindow-breadcrumb-toolbar .z-toolbarbutton {
	margin-left: 2px;
}
.adwindow-breadcrumb-toolbar .z-toolbar {
	background-image: none; 
	background-color: transparent; 
	border: none;
}
.adwindow-breadcrumb .breadcrumb-record-info.link {
}
.adwindow-breadcrumb .z-toolbarbutton-content {
	line-height: inherit;
}

<%-- dropdown menu icon --%>
<%-- Marble: no icon font, draw the caret as an SVG mask --%>
.adwindow-breadcrumb-menu::after {
	content: '';
	display: inline-block;
	width: 12px;
	height: 12px;
	margin-left: 3px;
	vertical-align: middle;
	background-color: currentColor;
	-webkit-mask: url(${c:encodeURL('~./zul/img/icons/chevron-down.svg')}) center / contain no-repeat;
	mask: url(${c:encodeURL('~./zul/img/icons/chevron-down.svg')}) center / contain no-repeat;
}

<%-- div container of detail tabbox --%>
.adwindow-detailpane {
	width: 100%; 
	overflow-y: visible;
}

.adwindow-detailpane-tabbox {
	width: 99%; 
	margin: auto;
}
.adwindow-detailpane-tabbox .z-tab-selected span.z-tab-text {
	cursor: pointer;
}
.adwindow-detailpane-tabbox .z-tab-selected span.z-tab-text:hover {
	text-decoration: underline;
}

.adwindow-detailpane-tabpanel {
	background-color: var(--zk-adwindow-breadcrumb-background-color);
}

<%-- toolbar of detail panel --%>
.adwindow-detailpane-toolbar {
	border: none;
	height: 2em;
	background: none;
}
.adwindow-detailpane-toolbar .z-toolbar-body {
	width: 100%;
}
.adwindow-detailpane-toolbar .z-toolbarbutton {
	display: inline-flex;
	padding: 0px;
	width: 20px;
	line-height: 14px;
}
.adwindow-detailpane-toolbar .z-toolbarbutton img {
	width: 16px;
	height: 16px;
}
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-normal,  
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-error {
	padding-left: 4px;
	margin-top: 2px;
}
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-normal .z-label,
.adwindow-detailpane-toolbar .z-toolbar-body .docstatus-error .z-label {
	${fontSizeM};
}
.adwindow-detailpane-toolbar .z-toolbarbutton-content {
	line-height: 14px;
	height: 16px;
}

.adwindow-detailpane-message {
	float: right;
}

<%-- south of grid view for record and paging navigation --%>
.adwindow-detailpane-adtab-grid-south {
	background-color: transparent; 
	position: absolute; 
	right: 0px; 
	top: 0px; 
	height: 24px;
}
.adwindow-detailpane-adtab-grid-south .z-paging {
	padding: 0px !important;
	height: 2em;
	border: none;
	background: var(--zk-adwindow-detailpane-grid-south-background-color);
}
.adwindow-detailpane-adtab-grid-south .z-paging .z-paging-inp {
	height: 16px;
	line-height: 16px;
}
.z-paging .z-paging-icon {
    font-size: var(--zk-icon-size-xs);
    font-weight: var(--zk-font-weight-regular);
}

<%-- south region of AD tab for detail panel --%>
.adwindow-gridview-detail {
	min-height: 200px;
	height: 35%;
}
.adwindow-gridview-detail .z-south-body {
	padding-top: 1px;
}

<%-- AD tab in detail panel with tab level greater than 0.
     Marble: the tab's own ::before is Marble's hover state layer, so the triangle is drawn before the tab text --%>
.adwindow-detailpane-sub-tab .z-tab-text::before {
	content: '';
	display: inline-block;
	width: 0px;
	height: 0px;
	box-sizing: content-box;
	vertical-align: middle;
	margin-right: 4px;
	border-top: 4px solid transparent;
	border-bottom: 4px solid transparent;
	border-left: 5px solid var(--zk-adwindow-sub-tab-border-color);
}

<%-- ad tab --%>
.adtab-content {
	margin: 0;
	padding: 0;
	border: none;
	position: relative;
}

.adtab-grid {
	margin-top: -1px;
	border: none !important;
}
.adtab-grid-south {
	border: none;
	height: 30px;
}
.adtab-grid-south .z-paging {
	border: none;
	padding: 0;
}
<%-- pager below the tab's grid (v10 and iceblue_c have the same row): as tall as a grid row instead of
     ZK 11's 40px (8px padding around 24px controls), with the window gutter at the sides. The grid
     footer has no class of its own; the detail pane keeps its pager in its toolbar. --%>
.z-vlayout-inner:has(> .adtab-grid) ~ .z-vlayout-inner > .z-div > .z-paging {
	height: var(--zk-list-item-height);
	padding: 0 var(--zk-window-gutter);
}
.z-vlayout-inner:has(> .adtab-grid) ~ .z-vlayout-inner > .z-div > .z-paging .z-paging-info {
	right: var(--zk-window-gutter);
}
<%-- the row being edited draws its checkbox as an editor 96% wide (Java); centre the box in it, as in the
     read-only rows --%>
.adtab-grid .z-row .z-checkbox {
	justify-content: center;
}
<%-- a header cell with only the select-all checkbox: the box's hover circle reaches 7px beyond it, so the
     22px cell overflows and showed a clipped ellipsis next to the box --%>
:is(.z-column-content, .z-listheader-content):has(> .z-checkbox),
.adtab-grid > .z-grid-header > table > tbody > tr.z-columns > th.z-column > .z-column-content:has(> .z-checkbox) {
	text-overflow: clip;
}
.adtab-grid > .z-grid-header > table > tbody > tr.z-columns > th.z-column > .z-column-content {
	text-overflow: ellipsis;	
}

.adtab-form {
	border:none !important;
	margin:0;
	padding:0;
}
<%-- border layout for west tree, center header panel and south detail panel --%>
.adtab-form-borderlayout {
	width: 100%; 
	height: 100%; 
	position: absolute;
}
.adtab-form-borderlayout .z-center-body {
	background-color: var(--zk-adwindow-status-background-color);
}

.adtab-form-borderlayout .z-grid-body {
	background-color: var(--zk-adwindow-status-background-color);
 }

<%-- collapsed detail panel: one row, the expand icon then the title, centred at the grid row height.
     (iceblue_c stacks the title above a centred icon; ZK 11 lays the bar out as a row from the left,
     so the icon sat under the title.) ZK measures the bar, so the grid above takes the rest. --%>
.adtab-form-borderlayout .z-south-collapsed {
	display: flex;
	align-items: center;
	justify-content: flex-start;
	column-gap: var(--zk-spacing-2);
	box-sizing: border-box;
	height: var(--zk-list-item-height);
	padding: 0 var(--zk-window-gutter);
}
.adtab-form-borderlayout .z-south-collapsed > .z-borderlayout-icon {
	position: static;
	flex: none;
	height: auto;
	margin: 0;
	font-size: var(--zk-icon-size-md);
	line-height: 1;
}
<%-- ZK 11 adds a title element to the bar; iDempiere sets no title, and the empty element took the row --%>
.adtab-form-borderlayout .z-south-collapsed > .z-south-title:empty {
	display: none;
}
.adtab-form-borderlayout .z-south-collapsed:before {
	content: '${u:cleanAmp(u:getMsg(u:getCtx(), "Detail"))}';
	order: 1;
	flex: none;
	white-space: nowrap;
	font-size: var(--zk-typescale-label-medium-size);
	font-weight: var(--zk-font-weight-semibold);
	line-height: var(--zk-spacing-5);
}

@media screen and (max-height: 767px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .z-south-collapsed > .z-borderlayout-icon.z-icon-chevron-up {
		display: none;
	}
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 50% !important;
	}
}
@media screen and (max-height: 600px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 60% !important;
	}
}
@media screen and (max-height: 500px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 70% !important;
	}
}
@media screen and (max-height: 400px) {
	.adtab-form-borderlayout.mobile.z-borderlayout > div > .adwindow-gridview-detail.z-south {
		height: 80% !important;
	}
}

@media screen and (min-width: 600px) {
    /* Tablets and bigger */
	.adwindow-detailpane-adtab-grid-south .z-paging ul>li {
  		display: inline!important;
	}
}

<%-- record info --%>
.activity-card {
	border: 1px solid var(--zk-adwindow-activity-card-border-color);
	border-top-left-radius: 2px;
	border-top-right-radius: 2px;
	border-bottom: 2px solid var(--zk-adwindow-activity-card-border-color);
	border-bottom-left-radius: 4px;
	border-bottom-right-radius: 4px;
	margin-left: 3px;
	margin-right: 3px;
}
.activity-card-spacing {
	margin-top: 8px;
}
.activity-card .help-content {
	font-size: var(--zk-typescale-body-medium-size);
	line-height: 1em;
}
.mobile .activity-card .help-content {
	font-size: var(--zk-typescale-body-large-size);
}
.record-info-dialog .record-info-radiogroup {
	padding: 4px 4px 8px 4px;
}
.record-info-dialog .record-info-changelog-table {
	margin-left: 3px;
	margin-right: 3px;
}

@media only screen 
  and (max-device-width: 700px) {
	.mobile .adtab-grid > .z-cell > .z-label {
		white-space: pre-line;
	}	
}
@media only screen 
  and (max-device-width: 700px) {
	.mobile .adtab-grid > .z-grid-header > table > tbody > tr.z-columns > th.z-column > .z-column-content {
		white-space: pre-line;
	}
}

.mobile-overflow-link {
	font-weight: var(--zk-font-weight-semibold); 
	text-decoration: none;
	transition: background 0.8s;
	background-position: center;
}
.mobile-overflow-link:active {
	background-color: var(--zk-adwindow-mobile-overflow-active-background-color);
  	background-size: 80%;
	transition: background 0s;
}
.adwindow-status-docstatus .z-label.mobile-overflow-link {
	width: 18px;
	cursor: pointer;
	display: inline-block;
}

.slide-right-out {
    animation: slide-right-out 0.3s forwards;
    animation-timing-function: ease-in;
}
@keyframes slide-right-out {
    0% { transform: translateX(0%); }
    100% { transform: translateX(100%); }
}
.slide-right-in {
    animation: slide-right-in 0.3s forwards;
    animation-timing-function: ease-out;
}
@keyframes slide-right-in {
    0% { transform: translateX(-100%); }
    100% { transform: translateX(0%); }
}

.slide-left-out {
    animation: slide-left-out 0.3s forwards;
    animation-timing-function: ease-in;
}
@keyframes slide-left-out {
    0% { transform: translateX(0%); }
    100% { transform: translateX(-100%); }
}
.slide-left-in {
    animation: slide-left-in 0.3s forwards;
    animation-timing-function: ease-out;
}
@keyframes slide-left-in {
    0% { transform: translateX(100%); }
    100% { transform: translateX(0%); }
}

@media only screen 
  and (max-device-width: 700px) {
	.adwindow-detailpane-toolbar .z-paging-button {
		margin-right: 2px;
	}
	.adwindow-detailpane-toolbar .z-paging-input {
		margin-left: 3px;
	}
	.adwindow-detailpane-toolbar .z-paging-text {
		margin-right: 3px;
	}
	.adwindow-detailpane-toolbar {
		padding-left: 0px;
		padding-right: 0px;
	}
}
@media only screen 
  and (max-device-width: 350px) {
 	.adwindow-detailpane-toolbar .z-paging-input {
		width: 30px;
	}
}
  

<%-- Marble: the detail toolbar is a flex row; the separator grew and pushed the record count over
     the record navigation. Keep the count after the buttons and the navigation on the right. --%>
.adwindow-detailpane-toolbar .z-toolbar-content > .z-separator-vertical {
	flex: 0 0 auto;
}
.adwindow-detailpane-toolbar .z-toolbar-content > .docstatus-normal,
.adwindow-detailpane-toolbar .z-toolbar-content > .docstatus-error {
	margin-right: auto;
}
