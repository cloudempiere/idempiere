<%@ page contentType="text/css;charset=UTF-8" %>
<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>

html,body {
	margin: 0;
	padding: 0;
	height: 100%;
	width: 100%;
	background-color: #D4E3F4;
	color: #333;
	font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue', sans-serif;
	overflow: hidden;
}

.z-html p{
	margin:0px;
}

[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue', sans-serif;
}
@media screen and (min-device-width: 2500px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: 15px;
	}
}
@media screen and (max-device-width: 2499px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: 14px;
	}
}
@media screen and (max-device-width: 1899px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: 13px;
	}
}
@media screen and (max-device-width: 1399px) {
	[class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
		font-size: 12px;
	}
}

<%-- Mobile/Tablet --%>
.tablet-scrolling {
	-webkit-overflow-scrolling: touch;
}
<%-- default font size for mobile --%>
.mobile [class*="z-"]:not([class*="z-icon-"]):not([class*="z-group-icon-"]) {
    font-size: 16px;
}
<%-- the not=xyz is needed to get this selected over standard zk rule --%>
.mobile [class*="z-icon-"]:not([class*="xyz"]), .mobile [class*="z-group-icon-"] {
    font-size: 16px;
}

<%-- vbox fix for firefox and ie --%>
table.z-vbox > tbody > tr > td > table {
	width: 100%;	
}

<%-- workflow activity --%>
.workflow-activity-form {
}
.workflow-panel-table {
	border: 0px;
}

<%-- payment form --%>
.payment-form-content {
}

<%-- decorate file drop area --%>
.attachment-drag-entered {
    border: 5px dashed #3fb900 !important;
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

<%-- ZK 11 no longer ships the icon layer in zul: the FontAwesome and ZK85Icons fonts and
     the z-icon-* classes. There is no ZK 11 Breeze jar, and Breeze 10.3 expects that layer
     in zul. The ZK 11 iceblue_c jar, always installed, carries it: include its classes,
     then point the fonts at its files (its own rules resolve against the current theme,
     which has no font files; a later rule with the same descriptors wins).
     The classes go in a cascade layer: loaded after ZK's own CSS, their base rule
     (display: inline-block on every z-icon-*) would otherwise show elements ZK hides,
     such as the panel drag handle. Unlayered rules always win over a layer. --%>
@layer idempiere-icon-layer {
<c:include page="~./iceblue_c/zul/font/font-awesome.css.dsp" />
}
@font-face {
	font-family: 'ZK85Icons';
	font-weight: normal;
	font-style: normal;
	src: url(${c:encodeURL('~./iceblue_c/zul/less/font/ZK85Icons.woff')}) format("woff"), url(${c:encodeURL('~./iceblue_c/zul/less/font/ZK85Icons.ttf')}) format("truetype");
}
@font-face {
	font-family: 'FontAwesome';
	font-weight: 900;
	font-style: normal;
	font-display: block;
	src: url(${c:encodeURL('~./iceblue_c/zul/less/font/fa-solid-900.woff2')}) format("woff2"), url(${c:encodeURL('~./iceblue_c/zul/less/font/fa-solid-900.ttf')}) format("truetype");
}
@font-face {
	font-family: 'FontAwesome';
	font-weight: 400;
	font-style: normal;
	font-display: block;
	src: url(${c:encodeURL('~./iceblue_c/zul/less/font/fa-regular-400.woff2')}) format("woff2"), url(${c:encodeURL('~./iceblue_c/zul/less/font/fa-regular-400.ttf')}) format("truetype");
}

<c:include page="fragment/font-icons.css.dsp" />

<c:if test="${u:isThemeHasCustomCSSFragment()}">
    <c:include page="fragment/custom.css.dsp" />
</c:if>