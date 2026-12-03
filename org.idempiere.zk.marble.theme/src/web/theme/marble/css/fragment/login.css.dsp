<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
/* Login page (LoginWindow: sign-in, role and reset-password panels), after the iDempiere
   UI/UX Figma prototype ("Desktop — Sign in", "Mobile — Sign in").
   Desktop: a quiet side panel and a 420px card. Phone: one white column.
   Labels sit above the fields at every width (preference.zul, loginLabelAboveInput).
   Sizes are variables on .login-box; the phone block only changes the variables. */

.login-window {
	background-color: color-mix(in srgb, var(--zk-color-primary) 4%, var(--zk-color-surface));
}

/* ---- Side panel: logo, product line, version facts, demo login hints ---- */
.login-window .login-west-panel {
	width: 320px;
	background-color: var(--zk-color-surface);
	border: 0;
	border-right: 1px solid var(--zk-color-outline-variant, rgba(0, 0, 0, .08));
}
.login-window .login-west-panel .z-west-body {
	padding: var(--zk-spacing-8, 32px) var(--zk-spacing-7, 28px);
	box-sizing: border-box;
}
/* WLogin makes the panel resizable; the handle is not part of this design.
   ZK sets its display inline, so it is made transparent instead. */
.login-window .z-west-splitter {
	opacity: 0;
	pointer-events: none;
}
.login-west-panel .login-vendor-title {
	color: var(--zk-color-on-surface);
	font-size: var(--zk-typescale-title-small-size, 14px);
	font-weight: var(--zk-font-weight-semibold);
	line-height: 1.35;
}
.login-west-panel .versionInfoBox,
.login-west-panel .loginInfoBox {
	margin: var(--zk-spacing-8, 32px) 0 0;
	padding: 0;
	background: transparent;
	border-radius: 0;
}
.login-west-panel .versionInfoBox table {
	width: 100%;
	border-collapse: collapse;
}
.login-west-panel .versionInfoBox td {
	border: 0;
	padding: 4px 0;
	vertical-align: top;
	text-align: left;
	font-size: var(--zk-typescale-body-small-size);
	line-height: 1.4;
}
.login-west-panel .versionInfoBox td:first-child {
	width: 40%;
	padding-right: var(--zk-spacing-3, 12px);
	color: var(--zk-text-secondary-color, rgba(0, 0, 0, .70));
}
.login-west-panel .versionInfoBox td:nth-child(2) {
	display: none;
}
.login-west-panel .versionInfoBox td:last-child {
	color: var(--zk-color-on-surface);
	overflow-wrap: anywhere;
}

/* ---- Card ---- */
.login-window .login-box {
	--login-gutter: 40px;
	--login-control-height: 40px;
	--login-field-font-size: var(--zk-typescale-body-medium-size);
	width: 420px;
	background-color: var(--zk-login-box-background-color);
	border: 1px solid var(--zk-color-outline-variant, rgba(0, 0, 0, .12));
	border-radius: 12px;
	box-shadow: 0 1px 3px rgba(0, 0, 0, .06), 0 8px 24px rgba(0, 0, 0, .06);
	overflow: hidden;
}
.login-window .login-box > .z-window-content {
	padding: 0;
	background-color: transparent;
}
.login-box-header {
	display: none;
}
.login-box-body,
.login-box-footer {
	width: 100%;
	padding: 0 var(--login-gutter);
	box-sizing: border-box;
	border-spacing: 0;
}
.login-box-body > tbody,
.login-box-body tr,
.login-box-body td {
	display: block;
	width: 100%;
	box-sizing: border-box;
}
.login-box-body td.login-label,
.login-box-body td.login-field {
	padding: 0;
	text-align: left;
}
.login-box-header-logo {
	padding: var(--zk-spacing-8, 32px) 0 var(--zk-spacing-2, 8px);
	text-align: center;
}
.login-box-header-logo .z-image {
	height: 96px;
	width: auto;
}
/* rows that only hold an empty label (above the checkboxes) */
.login-box-body tr:has(> td.login-label > .z-label:empty) {
	display: none;
}
/* the .mobile variant outweighs the mobile base size rule (16px on every element) */
.login-box-body td.login-label > .z-label,
.mobile .login-box .login-box-body td.login-label > .z-label {
	display: block;
	margin: var(--zk-spacing-4, 16px) 0 6px;
	font-size: var(--zk-typescale-body-medium-size);
	font-weight: var(--zk-font-weight-medium);
	color: var(--zk-color-on-surface);
}
/* reset link at the right end of the password label row */
.login-box-body td.login-label:has(> .z-a) {
	display: flex;
	justify-content: space-between;
	align-items: flex-end;
}
.login-box-body td.login-label > .z-a {
	margin-bottom: 6px;
	font-size: var(--zk-typescale-body-medium-size);
}

/* fields */
.login-box .login-field input.z-textbox,
.login-box .login-field .z-combobox,
.login-box .login-field .z-datebox {
	width: 100%;
	height: var(--login-control-height);
	box-sizing: border-box;
	border: 1px solid var(--zk-color-outline);
	border-radius: 6px;
}
.login-box .login-field input.z-textbox,
.login-box .login-field .z-combobox-input,
.login-box .login-field .z-datebox-input {
	font-size: var(--login-field-font-size);
	padding: 0 var(--zk-spacing-3, 12px);
	background-color: var(--zk-color-surface);
}
.login-box .login-field .z-combobox-input,
.login-box .login-field .z-combobox-button,
.login-box .login-field .z-datebox-input,
.login-box .login-field .z-datebox-button {
	height: 100%;
	border: 0;
}
.login-box .login-field input.z-textbox:focus,
.login-box .login-field .z-combobox:focus-within,
.login-box .login-field .z-datebox:focus-within {
	background-color: var(--zk-color-surface);
	border-color: var(--zk-color-primary);
	box-shadow: 0 0 0 1px var(--zk-color-primary);
	outline: none;
}
.login-box .login-field .z-combobox,
.login-box .login-field .z-datebox {
	display: flex;
}
.login-box .login-field .z-combobox-input,
.login-box .login-field .z-datebox-input {
	flex: 1;
	width: auto;
	min-width: 0;
}
.login-box .login-field .z-combobox-button,
.login-box .login-field .z-datebox-button {
	flex: 0 0 32px;
}

/* password field with the show/hide button over its right edge (LoginPanel btnShowPassword) */
.login-password-field {
	white-space: nowrap;
}
.login-box .login-field.login-password-field input.z-textbox {
	padding-right: calc(var(--login-control-height) + 4px);
}
.login-show-password.z-button {
	width: calc(var(--login-control-height, 36px) - 4px);
	min-width: 0;
	height: calc(var(--login-control-height, 36px) - 4px);
	margin-left: calc(2px - var(--login-control-height, 36px));
	padding: 0;
	border: 0;
	background: transparent;
	box-shadow: none;
	color: var(--zk-color-on-surface-variant);
	vertical-align: middle;
}
.login-show-password.z-button > [class*="z-icon-"] {
	color: var(--zk-color-on-surface-variant);
	font-size: var(--zk-icon-size-md);
}
/* iceblue_c's icon font calls the crossed eye eye-slash; Marble draws it with Lucide's eye-off */
.z-icon-eye-slash {
	--_icon: url(${c:encodeURL('~./zul/img/icons/eye-off.svg')});
}
.login-show-password.z-button:hover,
.login-show-password.z-button:focus-visible {
	background: color-mix(in srgb, var(--zk-color-on-surface) 8%, transparent);
}

/* both checkboxes on one line */
.login-box-body > tbody {
	display: flex;
	flex-wrap: wrap;
	column-gap: var(--zk-spacing-5, 20px);
}
.login-box-body tr:has(.z-checkbox) {
	width: auto;
	margin-top: var(--zk-spacing-4, 16px);
}
.login-box-body .z-checkbox {
	height: auto;
}
.login-box-body .z-checkbox-mold {
	margin-left: 0;
}
.login-box-body .z-checkbox-content,
.mobile .login-box .login-box-body .login-field .z-checkbox-content {
	font-size: var(--zk-typescale-label-large-size);
}

/* buttons: full-width sign-in button, help as a square icon button beside it */
.login-box-footer {
	height: auto;
	padding: var(--login-gutter);
}
.login-box-footer .confirm-panel,
.login-box-footer-pnl {
	width: 100%;
	margin: 0;
	padding: 0;
}
.login-box-footer .confirm-panel-left,
.login-box-footer .confirm-panel-center {
	display: none;
}
.login-box-footer .confirm-panel-right {
	display: flex;
	gap: var(--zk-spacing-2, 8px);
	width: 100%;
	padding: 0;
}
.login-box-footer .confirm-panel-right > .z-hlayout-inner:first-child {
	flex: 1;
}
.login-box-footer .login-btn {
	height: var(--login-control-height);
	min-width: var(--login-control-height);
	padding: 0 var(--zk-spacing-4, 16px);
}
.login-box-footer .btn-ok.login-btn {
	width: 100%;
	font-size: var(--zk-typescale-label-large-size);
}
/* the .mobile variant outweighs the mobile base size rule */
.login-box-footer .btn-help.login-btn,
.mobile .login-box .login-box-footer .btn-help.login-btn {
	padding: 0;
	font-size: 0;
}
.login-box-footer .btn-help.login-btn > [class*="z-icon-"] {
	font-size: var(--zk-icon-size-md);
}

/* ---- Reset-password screens (ResetPasswordPanel, PasswordResetPanel) ---- */
.password-reset-box .login-box-header {
	display: block;
	padding: var(--login-gutter) var(--login-gutter) 0;
}
.password-reset-box .login-box-header-txt {
	color: var(--zk-login-header-text-color);
	font-size: var(--zk-typescale-title-large-size);
	font-weight: var(--zk-font-weight-semibold);
}
.password-reset-message {
	display: block;
	margin: var(--zk-spacing-2, 8px) 0;
	text-align: center;
	color: var(--zk-text-secondary-color, rgba(0, 0, 0, .70));
}
/* one labelled action, with "Back" as a text link below it */
.password-reset-box .login-box-footer .confirm-panel-right {
	flex-direction: column;
	gap: var(--zk-spacing-1, 4px);
}
.password-reset-box .login-box-footer .btn-cancel.login-btn {
	width: 100%;
	background: transparent;
	color: var(--zk-color-primary);
	box-shadow: none;
	font-size: var(--zk-typescale-label-large-size);
}
.password-reset-box .login-box-footer .btn-cancel.login-btn:hover {
	background: color-mix(in srgb, var(--zk-color-primary) 8%, transparent);
}
.password-reset-box .login-box-footer .btn-cancel.login-btn [class*="z-icon-"] {
	display: none;
}

/* ---- Phone: a single white column; fields 44px high (touch target) with 16px text,
   so iOS does not zoom in on focus ---- */
@media screen and (max-width: 659px) {
	.login-window {
		background-color: var(--zk-login-box-background-color);
	}
	/* WLogin collapses the side panel on a phone; the collapsed bar would show
	   only an expand arrow. ZK sets its display inline, so the bar is given no
	   width (ZK places the content after it) and made transparent. */
	.login-window .z-west-collapsed {
		width: 0;
		min-width: 0;
		padding: 0;
		border: 0;
		overflow: hidden;
		opacity: 0;
		pointer-events: none;
	}
	.login-window .login-box {
		--login-gutter: 24px;
		--login-control-height: 44px;
		--login-field-font-size: var(--zk-mobile-font-size);
		width: min(100vw, 400px);
		border: 0;
		border-radius: 0;
		box-shadow: none;
	}
	.password-reset-message {
		text-align: left;
	}
}

/* SSO buttons */
.sso-login-btn {
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    width: 65% !important;
    max-width: 300px;
    border-radius: 20px !important;
    overflow: hidden;
    padding: 8px 15px !important;
}

.sso-login-btn img {
    position: absolute;
    left: 15px;
    height: 24px;
    margin-right: 0;
}

.sso-login-btn.icon-only img {
    margin: 0 !important;
    height: 24px;
}

@media (max-width: 600px) {
    .sso-login-btn {
        width: 95% !important;
        overflow: hidden;
    	text-overflow: ellipsis;
    }
}
