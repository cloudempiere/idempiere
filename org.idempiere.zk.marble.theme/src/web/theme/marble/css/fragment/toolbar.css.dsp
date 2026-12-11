<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%-- z-toolbar customization --%>
.toolbar {
	padding: 0px;
}

.toolbar-button {
	background-color: var(--zk-toolbar-button-background-color); 	
	margin-left: 1px; 
	margin-right: 1px; 
	width: 28px; 
	height: 28px;
	padding: 1px;
}
.toolbar-button .z-toolbarbutton-content {
	width: 24px;
	height: 24px;
	padding: 1px;
	border: none;	
}

<%-- toolbar button in overflow popup --%>
.toolbar-overflow-popup-vertical .toolbar-button, 
.toolbar-overflow-popup-vertical .toolbar-button .z-toolbarbutton-content {
	width: auto;
}

.depressed img {
	border-width: 1px;
	border-color: var(--zk-toolbar-depressed-border-color);
	background-color: var(--zk-toolbar-depressed-background-color);
	padding: 0px 1px 0px 1px;
}

.disableFilter img {
	opacity: 0.2;
	filter: progid : DXImageTransform . Microsoft . Alpha(opacity = 20);
	-moz-opacity: 0.2;
	background-color: var(--zk-toolbar-button-background-color);
}

.z-toolbar {
	padding: 4px 13px 4px 4px;
}

.z-toolbar.z-toolbar-tabs {
	padding-top: 0px;
	padding-bottom: 0px;
}
.z-toolbar-start{
	width:100%;
}
.z-toolbarbutton [class^="z-icon-"] {
	color: inherit;
}
.z-toolbarbutton.toolbarbutton-with-text [class^="z-icon-"] {
	padding-right: 4px;
}
.z-toolbarbutton.xlarge-toolbarbutton [class^="z-icon-"] {
	font-size: var(--zk-icon-size-xl);
}
.z-toolbarbutton.large-toolbarbutton [class^="z-icon-"] {
	font-size: var(--zk-icon-size-lg);
}
.z-toolbarbutton.medium-toolbarbutton [class^="z-icon-"] {
	font-size: var(--zk-icon-size-md);
}
.z-toolbarbutton.small-toolbarbutton [class^="z-icon-"] {
	font-size: var(--zk-icon-size-xs);
}
.z-toolbarbutton {
	display: inline-flex;	
	align-items: center;
	color: var(--zk-toolbar-button-text-color);
	flex-shrink: 0;
}
.z-toolbarbutton .z-toolbarbutton-content {
	display: inline-flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
}
.z-toolbar-content {
	display:flex;
	align-items: center;
}
.z-toolbar.space-between-content .z-toolbar-content {
	justify-content: space-between;
}
.z-toolbarbutton-checked {
	color: var(--zk-toolbar-button-checked-color) !important;
	background-color: var(--zk-toolbar-button-checked-background-color) !important;
}
.z-toolbarbutton[disabled], .z-toolbarbutton[disabled]:hover {
	background-color: var(--zk-toolbar-button-background-color);
}
<%-- Marble: use Marble's own (gray) state layer and focus ring instead of a solid blue fill --%>
.z-toolbarbutton:focus {
    color: revert-layer;
    background-color: revert-layer;
}

<%-- toolbar button with font icon --%>
@media screen and (max-width: 767px) {
	.font-icon-toolbar-button.toolbar-button [class^="z-icon-"] {
		font-size: var(--zk-icon-size-toolbar);
		color: inherit;
	}
}
@media screen and (min-width: 768px) {
	.font-icon-toolbar-button.toolbar-button [class^="z-icon-"] {
		font-size: var(--zk-icon-size-toolbar);
		color: inherit;
	}
}

.font-icon-toolbar-button.toolbar-button {
	color :var(--zk-toolbar-button-text-color);
}
.font-icon-toolbar-button.toolbar-button:hover {
	color: var(--zk-toolbar-button-text-color);
	background-color: revert-layer;
}
.font-icon-toolbar-button.toolbar-button, .font-icon-toolbar-button.toolbar-button .z-toolbarbutton-content {
	display:inline-flex;
	align-items: center;
	justify-content: center; 
}
.font-icon-toolbar-button .z-toolbarbutton-content {
	color: inherit;
}
.font-icon-menuitem i {
	vertical-align: middle;
}
.toolbar-overflow-popup-vertical .font-icon-toolbar-button.toolbar-button, 
.toolbar-overflow-popup-vertical .font-icon-toolbar-button.toolbar-button .z-toolbarbutton-content {
	justify-content: flex-start;
}

.toolbar-searchbox {
    margin-right: 10px;
    margin-left: 10px;
    border: 1px;
}
@media screen and (max-width: 768px) {
  .toolbar-searchbox {
    display: none;
    width: 0px;
  }
}

<%-- Marble styles a toolbar in a borderlayout north region as a blue app bar (white icons, title-size labels).
     iDempiere uses such toolbars as plain tool rows (Find, Attachment, Workflow Editor): keep them plain --%>
.z-north .z-toolbar {
	background-color: var(--zk-toolbar-bg);
	color: inherit;
	border-bottom: 1px solid var(--zk-toolbar-border-color);
}
.z-north .z-toolbar .z-toolbarbutton,
.z-north .z-toolbar .z-menubar .z-menu-content {
	color: var(--zk-toolbar-button-text-color);
}
.z-north .z-toolbar .z-toolbarbutton::before {
	background-color: currentColor;
}
.z-north .z-toolbar .z-span,
.z-north .z-toolbar .z-label {
	color: inherit;
	font-size: inherit;
	font-weight: inherit;
}

<%-- Marble: window toolbar icons with a 2.5 stroke (Lucide's 2 is 1.5px at 18px, too thin to recognise at a glance).
     Copies in images/toolbar-icons, see the LICENSE there; every other icon keeps ZK's originals (UX agenda IDW-18, W3). --%>
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Archive {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/archive.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Attachment {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/paperclip.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-AttributeForm {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/sliders-horizontal.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Chat {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/messages-square.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Copy {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/copy.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-CSVImport {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/file-spreadsheet.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Customize {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/columns.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Delete {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/minus.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Detail {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/chevron-down.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Export {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/cloud-download.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-FileImport {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/cloud-upload.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Find {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/search.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Help {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/circle-help.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Ignore {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/undo.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Label {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/tag.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Lock {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/unlock-keyhole.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Multi {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/table.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-New {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/plus.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Parent {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/chevron-up.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-PostIt {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/sticky-note.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Print {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/printer.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Process {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/cog.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Product {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/shopping-cart.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-QuickForm {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/list-check.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Refresh {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/refresh-cw.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Report {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/newspaper.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Request {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/square-check.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-Save {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/save.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-SaveCreate {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/square-plus.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-ShowMore {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/ellipsis-vertical.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-WorkFlow {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/git-branch.svg')});
}
.adwindow-toolbar .font-icon-toolbar-button .z-icon-ZoomAcross {
	--_icon: url(${c:encodeURL('~./theme/marble/images/toolbar-icons/zoom-in.svg')});
}
