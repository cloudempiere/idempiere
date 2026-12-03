<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
tr.z-group {
	background: var(--zk-group-row-background-color) repeat-x 0 0;
}

.z-group-header .z-label {
	color: var(--zk-group-header-text-color);
	width: auto;
	font-weight: var(--zk-font-weight-semibold); <%-- Marble: three weights (400/500/600); bold 700 was used only here --%>
	font-size: var(--zk-typescale-body-medium-size);
}

.z-group td.z-group-inner {
	overflow: hidden !important;
	border-bottom: 1px solid var(--zk-group-header-text-color) !important;
	border-top: 0px !important;
	padding: 1px 2px;
	background: var(--zk-group-inner-background-color) !important;
}
.mobile .z-group td.z-group-inner {
    padding: 8px 2px;
}
.mobile .z-group td.z-group-inner .z-group-icon {
    height: 24px;
    line-height: 24px;
    font-size: var(--zk-icon-size-lg);
}
.mobile .z-group td.z-group-inner .z-label {
    line-height: 24px;
}

/* Marble: no icon font, draw the group arrow as an SVG mask (same as z-icon-*) */
.z-group-icon {
	display: inline-flex;
	align-items: center;
}
<%-- Marble: header cell padding and arrow centred on the title (the arrow sat on the text baseline at the cell edge) --%>
.z-group td.z-group-inner {
	padding: 6px 8px 4px;
}
.z-group-header-body {
	display: flex;
	align-items: center;
	gap: 4px;
}
.z-group-header-body > .z-label {
	flex: 0 0 auto;
	overflow: visible;
	text-overflow: clip;
}
.z-group-icon-close {
	--_icon: url(${c:encodeURL('~./zul/img/icons/chevron-right.svg')});
}
.z-group-icon-open {
	--_icon: url(${c:encodeURL('~./zul/img/icons/chevron-down.svg')});
}
.z-group-icon-close::before,
.z-group-icon-open::before {
	content: '';
	display: inline-block;
	width: 1em;
	height: 1em;
	background-color: currentColor;
	-webkit-mask: var(--_icon) center / contain no-repeat;
	mask: var(--_icon) center / contain no-repeat;
}

div.z-listbox-body .z-listgroup-header {
	padding-top: 4px;
    padding-bottom: 4px;
	border-bottom: 1px solid var(--zk-group-list-header-border-color);
}
.z-listgroup-header-content > .z-listitem-checkable.z-listitem-checkbox {
	display: none;
}
.z-listgroup-icon {
	display: inline-block;
	font-weight: var(--zk-font-weight-semibold);
	font-style: normal;
	height: 22px;
	width: 22px;
	font-size: var(--zk-icon-size-md);
	padding-top: 2px;
}
<%-- Marble: SVG masks instead of Font Awesome glyphs --%>
.z-icon-listgroup-close {
	--_icon: url(${c:encodeURL('~./zul/img/icons/chevron-right.svg')});
}
.z-icon-listgroup-open {
	--_icon: url(${c:encodeURL('~./zul/img/icons/chevron-down.svg')});
}
<%-- Marble: the first field row of an open group sat on the header's underline --%>
.grid-layout tr.z-group + tr > td {
	padding-top: 8px;
}
