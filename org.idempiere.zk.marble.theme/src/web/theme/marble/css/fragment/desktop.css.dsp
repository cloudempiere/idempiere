<%@ taglib uri="http://www.idempiere.org/dsp/web/util" prefix="u" %>
<%-- header --%>
.desktop-north {
	background-color: var(--zk-desktop-header-background-color);
	border-bottom: 1px solid var(--zk-desktop-header-border-color) !important;
}
<%-- left panel for logo and global search --%>
.desktop-header-left {
	margin: 0;
	margin-left: 1px;
	margin-top: 1px;
	background-color: transparent !important; 
	border: none !important;
}

.desktop-header {
	background-color: ${u:sysConfig("ZK_DESKTOP_HEADER_BACKGROUND_COLOR", "#ffffff")}; <%-- SysConfig with default to #ffffff --%>
	width: 100%;
	height: 46px;
	padding-left: 4px;
}

.desktop-header.mobile {
	height: 36px;
	padding: 4px 4px;
}
.desktop-header.mobile .systemStatus {
	display:none;
}

<%-- user name and links --%>
.desktop-header-font {
	font-size: var(--zk-typescale-body-small-size);
}

<%-- popup container for collapsed desktop header --%>
.desktop-header-popup {
	width: 800px;
	border-radius: 2px;
	border: none;
	right: 1px;
}
.desktop-header-popup, .desktop-header-popup > .z-window-content {
	background-color: var(--zk-desktop-header-background-color);
}

.desktop-header-popup .desktop-header {
	border: none;
	height: 100% !important;
}

<%-- right panel for user name, notifications, and links --%>
.desktop-user-panel {
	float: right;
	height: 45px;
	margin-right: 8px;
	width: auto;
	display: inline-flex;
	align-items: center;
}
.desktop-user-panel .z-hlayout-inner {
	padding-right: 0 !important;
	display: inline-flex;
	align-items: center;
}
.desktop-user-panel tr {
	vertical-align: middle;
}
.desktop-user-panel.mobile .desktop-header-font.desktop-header-username {
	font-weight: var(--zk-font-weight-semibold);
    white-space: nowrap;
}
.desktop-user-panel.mobile {
    height: auto;
}
.desktop-user-panel .z-toolbarbutton:hover {
	background: var(--zk-desktop-header-hover-background-color);
	color: var(--zk-desktop-header-hover-color);
}

<%-- Notification Bell --%>
.desktop-header-notification-btn {
	position: relative;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 34px;
	height: 34px;
	margin-right: 8px;
	border-radius: 6px;
	cursor: pointer;
	color: var(--zk-color-on-surface-variant);
	transition: background-color 0.15s ease, color 0.15s ease;
}
.desktop-header-notification-btn:hover {
	background-color: var(--zk-desktop-header-hover-background-color);
	color: var(--zk-color-on-surface);
}
.desktop-header-bell-icon {
	font-size: var(--zk-icon-size-md);
}
.desktop-header-notification-badge {
	position: absolute;
	top: 2px;
	right: 2px;
	min-width: 16px;
	height: 16px;
	line-height: 16px;
	padding: 0 4px;
	font-size: var(--zk-typescale-label-small-size);
	font-weight: var(--zk-font-weight-semibold);
	text-align: center;
	color: #ffffff;
	background-color: #e0f2fe;
	border-radius: 8px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, 0.15);
}

<%-- User Profile Chip --%>
.desktop-header-user-chip {
	display: inline-flex;
	align-items: center;
	padding: 3px 8px 3px 4px;
	border-radius: 20px;
	cursor: pointer;
	border: 1px solid transparent;
	transition: background-color 0.15s ease, border-color 0.15s ease;
}
.desktop-header-user-chip:hover {
	background-color: var(--zk-desktop-header-hover-background-color);
	border-color: var(--zk-desktop-header-border-color);
}
.desktop-header-user-avatar {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 28px;
	height: 28px;
	border-radius: 50%;
	background-color: var(--zk-color-primary);
	color: var(--zk-color-on-primary);
	font-size: var(--zk-typescale-label-medium-size);
	font-weight: var(--zk-font-weight-semibold);
	letter-spacing: 0.5px;
	margin-right: 6px;
	flex-shrink: 0;
}
.desktop-header-user-meta {
	display: flex;
	flex-direction: column;
	text-align: left;
	margin-right: 6px;
	max-width: 200px;
}
@media screen and (max-width: 600px) {
	.desktop-header-user-meta {
		display: none;
	}
}
.desktop-header-username {
	font-size: var(--zk-typescale-body-medium-size);
	font-weight: var(--zk-font-weight-semibold);
	color: var(--zk-color-on-surface);
	line-height: 14px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
.desktop-header-usersub {
	font-size: var(--zk-typescale-body-small-size);
	color: var(--zk-color-on-surface-variant);
	line-height: 14px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
.desktop-header-user-caret {
	font-size: var(--zk-icon-size-xs);
	color: var(--zk-color-on-surface-variant);
}

<%-- User Menu Popup --%>
.user-panel-popup {
	min-width: 260px;
	padding: 0 !important;
	border-radius: 8px !important;
	box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -4px rgba(0, 0, 0, 0.1) !important;
	border: 1px solid #e2e8f0 !important;
	background: #ffffff !important;
}
.user-panel-popup .z-popup-content {
	padding: 0 !important;
}
.user-menu-layout {
	padding: 12px 0 8px 0;
	width: 100%;
}
.user-menu-profile-card {
	padding: 4px 16px 10px 16px;
	display: flex;
	align-items: center;
}
.user-menu-avatar-big {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background-color: var(--zk-color-primary);
	color: var(--zk-color-on-primary);
	font-size: var(--zk-typescale-title-medium-size);
	font-weight: var(--zk-font-weight-semibold);
	margin-right: 12px;
	flex-shrink: 0;
}
.user-menu-info {
	display: flex;
	flex-direction: column;
	overflow: hidden;
}
.user-menu-name {
	font-size: var(--zk-typescale-title-small-size);
	font-weight: var(--zk-font-weight-semibold);
	color: var(--zk-color-on-surface);
}
.user-menu-email {
	font-size: var(--zk-typescale-body-small-size);
	color: var(--zk-color-on-surface-variant);
}
.user-menu-org, .user-menu-warehouse, .user-menu-role {
	font-size: var(--zk-typescale-body-small-size);
	color: var(--zk-color-on-surface-variant);
	margin-top: 2px;
}
.user-menu-separator.z-separator {
	margin: 6px 0;
	background: #f1f5f9;
	border-bottom: 1px solid #e2e8f0;
}
.user-menu-actions {
	padding: 2px 8px;
}
.user-menu-item.z-toolbarbutton {
	display: flex !important;
	align-items: center !important;
	width: 100% !important;
	padding: 7px 10px !important;
	border-radius: 6px !important;
	font-size: var(--zk-typescale-body-medium-size) !important;
	color: var(--zk-color-on-surface) !important;
	text-align: left !important;
	border: none !important;
	transition: background-color 0.15s ease, color 0.15s ease;
}
.user-menu-item.z-toolbarbutton:hover {
	background-color: #f1f5f9 !important;
	color: var(--zk-color-on-surface) !important;
}
.user-menu-item [class^="z-icon-"] {
	font-size: var(--zk-icon-size-sm);
	width: 20px;
	text-align: center;
	margin-right: 8px;
	color: var(--zk-color-on-surface-variant);
}
.user-menu-item:hover [class^="z-icon-"] {
	color: var(--zk-color-primary);
}
.user-menu-logout.z-toolbarbutton {
	color: #ef4444 !important;
	margin: 0 8px !important;
	width: calc(100% - 16px) !important;
}
.user-menu-logout.z-toolbarbutton:hover {
	background-color: #fef2f2 !important;
	color: #dc2626 !important;
}
.user-menu-logout [class^="z-icon-"] {
	color: #ef4444;
}

<%-- Notification Popup --%>
.notification-popup {
	width: 320px;
	padding: 0 !important;
	border-radius: 8px !important;
	box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -4px rgba(0, 0, 0, 0.1) !important;
	border: 1px solid #e2e8f0 !important;
	background: #ffffff !important;
}
.notification-popup .z-popup-content {
	padding: 0 !important;
}
.notification-popup-layout {
	padding: 0;
	width: 100%;
	max-height: 420px;
	overflow-y: auto;
}
@media screen and (max-height: 419px) {
	.notification-popup-layout {
		max-height: 100%;
	}
}
.notification-popup-header {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 10px 14px;
	border-bottom: 1px solid #e2e8f0;
	background-color: #f8fafc;
	border-top-left-radius: 8px;
	border-top-right-radius: 8px;
}
.notification-popup-title {
	font-size: var(--zk-typescale-title-small-size);
	font-weight: var(--zk-font-weight-semibold);
	color: var(--zk-color-on-surface);
}
.notification-item-row {
	display: flex;
	align-items: center;
	padding: 8px 10px;
	border-radius: 6px;
	cursor: pointer;
	transition: background-color 0.15s ease;
	margin-bottom: 2px;
}
.notification-item-row:hover {
	background-color: #f1f5f9;
}
.notification-item-icon {
	font-size: var(--zk-icon-size-sm);
	width: 22px;
	text-align: center;
	margin-right: 8px;
	color: var(--zk-color-on-surface-variant);
}
.notification-item-row.has-unread .notification-item-icon {
	color: var(--zk-color-primary);
}
.notification-item-name {
	font-size: var(--zk-typescale-body-medium-size);
	color: var(--zk-color-on-surface);
	flex-grow: 1;
}
.notification-item-badge {
	font-size: var(--zk-typescale-label-small-size);
	font-weight: var(--zk-font-weight-semibold);
	padding: 2px 7px;
	border-radius: 10px;
	margin-left: 8px;
}
.notification-item-badge.unread {
	background-color: #e0f2fe;
	color: var(--zk-color-primary);
}
.notification-item-badge.zero {
	background-color: #f1f5f9;
	color: var(--zk-color-on-surface-variant);
}
.notification-empty-text {
	font-size: var(--zk-typescale-body-small-size);
	color: var(--zk-color-on-surface-variant);
	display: flex;
	align-items: center;
	padding: 8px 10px;
	border-radius: 6px;
	margin-bottom: 2px;
	flex-grow: 1;
}

<%-- main desktop layout (border layout) --%>
.desktop-layout {
	position: absolute; 
	border: none;
}
.desktop-north, .desktop-center {
	border: none;
}
.desktop-center {
	padding-top: 1px;
}
.desktop-center > .z-center-body {
	padding: 0px;
}

<%-- tabbox for application windows --%>
.desktop-tabbox {
	padding-top: 0px; 
	border: none;
}
@media screen and (max-width: 360px) {
	.desktop-tabbox .z-tab {
		max-width: 190px;
	}
}
.desktop-tabbox .z-tab .z-tab-text {
	padding-top: 0px;
	padding-bottom: 0px;
}
.desktop-tabbox > .z-tabpanels {
	flex-grow: 1 1 0;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs-body {
	padding: 0px !important;
	margin: 0px !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs-body .z-toolbarbutton {
	padding: 0px !important;
	border: 1px solid transparent !important;
	margin: 0px !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs .z-toolbarbutton-hover {
	border: none !important;
	padding: 0px !important;
	margin: 0px !important;
}
.desktop-tabbox .z-tabs .z-toolbar-tabs .z-toolbarbutton-hover .z-toolbarbutton-content {
	background-image: none !important;
	background-color:var(--zk-desktop-tab-toolbar-hover-background-color) !important;
	padding: 0px !important;
	margin: 0px !important;
	-webkit-box-shadow:inset 0px 0px 3px var(--zk-desktop-tab-toolbar-hover-shadow-color);
	-moz-box-shadow:inset 0px 0px 3px var(--zk-desktop-tab-toolbar-hover-shadow-color);	
	-o-box-shadow:inset 0px 0px 3px var(--zk-desktop-tab-toolbar-hover-shadow-color);	
	-ms-box-shadow:inset 0px 0px 3px var(--zk-desktop-tab-toolbar-hover-shadow-color);	
	box-shadow:inset 0px 0px 3px var(--zk-desktop-tab-toolbar-hover-shadow-color);
}
.desktop-tabbox.z-tabbox > .z-tabbox-icon.z-tabbox-left-scroll,
.desktop-tabbox.z-tabbox > .z-tabbox-icon.z-tabbox-right-scroll {
	line-height: 30px;
}
.desktop-tabbox.z-tabbox  > .z-tabs > .z-tabs-content .z-tab-image {
	width: 16px;
	height: 16px;
}

.desktop-tabpanel {
	margin: 0;
	padding: 0;
	border: 0;
	position: relative !important;
}
.desktop-tabpanel > .z-window-embedded {
	border: none;
}
<%-- the home tab panel --%>
.desktop-home-tabpanel {
	width: 100% !important;
}
.desktop-home-tabpanel .z-hlayout-inner {
	padding: 5px !important;
}

<%-- left panel for side gadgets --%>
.desktop-left-column {
	width: 200px;
	border: none;
	border-right: 1px solid var(--zk-desktop-column-border-color);
	background-color: var(--zk-desktop-column-background-color);
	padding-top: 2px; 
}
.desktop-left-column + .z-west-splitter,  .desktop-left-column.z-west {
	border-top: none; 
	border-right: 1px solid transparent;
}
.desktop-left-column .z-west-body {
	border-right: none;
}

<%-- right panel for side gadgets --%>
.desktop-right-column {
	width: 200px;
	border: none;
	border-left: 1px solid var(--zk-desktop-column-border-color);
	background-color: var(--zk-desktop-column-background-color);
	padding-top: 2px; 
}
.desktop-right-column + .z-east-splitter,  .desktop-right-column.z-east {
	border-top: none; 
	border-left: 1px solid transparent;
}
.desktop-right-column .z-east-body {
	border-left: none;
}
.desktop-layout > div > .z-west-collapsed, .desktop-layout > div > .z-east-collapsed {
	border-top: none;
}
.desktop-left-column .z-anchorlayout, .desktop-right-column .z-anchorlayout {
	overflow-x: hidden;
}

<%-- dashboard layout --%>
.z-anchorlayout { overflow:auto }
.z-anchorchildren { overflow:visible }
.z-anchorchildren .z-hlayout {
	white-space: normal;
}

<%-- popup for application menu tree --%>
.desktop-menu-popup {
	z-index: 9999;
}
<%-- bottom toolbar of application menu tree popup: one line above it (was the panel's, the toolbar's
     top and bottom borders) and no table cell spacing around its controls --%>
.desktop-menu-popup .z-panel-bottom {
	border-top: 0;
}
.desktop-menu-toolbar.z-toolbar {
	padding: var(--zk-spacing-2) 0 0;
	border: 0;
	border-top: 1px solid var(--zk-desktop-column-border-color);
}
<%-- Marble gives toolbars a 48px minimum height and buttons 36px; here the buttons are list rows high --%>
.desktop-menu-toolbar.z-toolbar,
.desktop-menu-toolbar > .z-toolbar-content {
	min-height: 0;
}
.desktop-menu-toolbar .z-toolbarbutton {
	min-height: 0;
	height: var(--zk-list-item-height);
	padding: 0 var(--zk-spacing-2);
}
.desktop-menu-toolbar .z-toolbarbutton [class*="z-icon-"] {
	font-size: var(--zk-icon-size-md);
}

<%-- desktop window container --%>
.window-container-toolbar-btn.z-toolbarbutton {
	width: 28px;
}
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content img {
	width: 22px;
	height: 22px;
	padding: 3px 3px;
}
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content [class^="z-icon"] {
	padding: 3px 3px;
	font-size: var(--zk-icon-size-md);
	color: var(--zk-desktop-toolbar-icon-color);
}
.window-container-toolbar > .z-toolbar-content,
.window-container-toolbar-btn.z-toolbarbutton, 
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content,
.window-container-toolbar-btn.z-toolbarbutton .z-toolbarbutton-content [class^="z-icon"] {
	display:inline-flex;
	align-items: center;
	justify-content: center;
	border-bottom: 0px; 
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton {
	width: auto;	
	padding: 2px 3px;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton > .z-toolbarbutton-content {
	font-size: var(--zk-typescale-label-large-size);
	padding-right: 6px;
}
.window-container-toolbar-btn.tab-list.z-toolbarbutton > .z-toolbarbutton-content > i {
	padding-right: 0px;
	margin-right: -4px;
	font-size: var(--zk-icon-size-md);
}

<%-- Marble: the avatar letter takes the avatar's on-primary color (the generic .z-label color made it dark) --%>
.desktop-header-user-avatar .z-label,
.user-menu-avatar-big .z-label {
	color: inherit;
}
