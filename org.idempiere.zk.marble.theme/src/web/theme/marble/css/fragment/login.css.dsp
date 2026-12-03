<%@ taglib uri="http://www.zkoss.org/dsp/web/core" prefix="c" %>
.login-window {
	background-color: var(--zk-login-window-background-color);
}

.login-window .z-window-content {
	background-color: var(--zk-login-window-background-color);
}

.login-box-body {
	width: 720px;
	background-color: var(--zk-login-box-background-color);
	padding: 0px 5px 0px 0px;
	margin: 0;
	text-align: center;
}

.login-box-header {
	background-color: var(--zk-login-box-background-color);
	width: 720px;
	border-radius: 10px 10px 0px 0px;
	padding-left: 30px;
	padding-top: 30px;
	padding-right: 30px;
	box-sizing: border-box;
}

.login-box-header-txt {
	font-weight: var(--zk-font-weight-semibold);
	position: relative;
	display: inline-block;
	text-align: left;
	padding: 10px;
	color: var(--zk-login-header-text-color) !important;
	width: 100%;	
	font-size: var(--zk-typescale-title-large-size) !important;
}

.login-box-header-logo {
	padding-bottom: 25px !important;
}

.login-box-footer {
	height: 130px;
	width: 720px;
	background-color: var(--zk-login-box-background-color);
	border-radius: 0px 0px 10px 10px;
	padding-left: 30px;
  	padding-right: 30px;
  	box-sizing: border-box;
}

.login-box-footer .confirm-panel {
	width: 600px !important;
}

.login-box-footer-pnl {
	width: 604px;
	margin-left: 10px;
	margin-right: 10px;
	padding-top: 60px !important;
}

.login-label {
	color: var(--zk-login-label-color);
	text-align: right;
	width: 40%;
	padding: 2px !important;
}

.login-field {
	text-align: left;
	width: 55%;
	padding: 2px !important;
}

.login-field input:not([type="checkbox"]) {
	width: 220px !important;
}

.login-btn {
	padding: 4px 20px !important;
}

.login-east-panel, .login-west-panel {
	width: 380px;
	background-color: var(--zk-login-side-panel-background-color); 
	position: relative;
	border: none;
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

@media screen and (max-width: 659px) {
	.login-box-body, .login-box-header, .login-box-footer {
		background-image: none;
		width: 90%;
	}
	.login-box-footer .confirm-panel, .login-box-footer-pnl {
		width: 100% !important;
        margin: 0px;
	}
	.login-box-footer {
		padding-left: 10px;
		padding-right: 10px;
    }
	.login-box-header-txt {
		display: none;
	}
}
@media screen and (max-height: 600px) {
	.login-box-header-txt {
		display: none;
	}
	.login-box-body, .login-box-header, .login-box-footer {
		background-image: none;
	}
	.login-box-body {
		padding-bottom: 10px;
	}
	.login-box-header {
		height: 0px;
	}
}
@media screen and (max-device-width: 500px) {
	.login-field input:not([type="checkbox"]) {
		width: 100% !important;
	}
}
@media screen and (max-device-width: 380px) {
	.login-west-panel {
		width: 350px;
	}
}
@media screen and (max-width: 359px) {
	.login-window .z-center > .z-center-body .z-window.z-window-embedded > .z-window-content {
		padding: 5px
	}
}

/* Password reset (IDEMPIERE-7060) */
.password-reset-message {
	display: block;
	text-align: center;
	margin: 4px 0;
}

/* Password field with the show/hide button over its right edge (LoginPanel btnShowPassword) */
.login-password-field {
	white-space: nowrap;
}
.login-password-field input.z-textbox {
	padding-right: 36px;
}
.login-show-password.z-button {
	width: 32px;
	min-width: 32px;
	height: 32px;
	margin-left: -34px;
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

/* Reset link on the password label row when labels are above the fields */
td.login-label.form-label-above-input:has(> .z-a) {
	display: flex;
	justify-content: space-between;
	align-items: flex-end;
}

/* Mobile sign-in, after the iDempiere UI/UX Figma prototype ("Mobile — Sign in").
   Theme only: a single white column, full-width fields and button, compact checkboxes.
   Fields are 44px high (touch target) with 16px text, so iOS does not zoom in on focus. */
@media screen and (max-width: 659px) {
	.login-window,
	.login-window .z-window-content {
		background-color: var(--zk-login-box-background-color);
	}
	/* the collapsed side panel shows only an expand arrow on a phone */
	.login-window .z-west-collapsed {
		display: none !important;   /* ZK sets display inline */
	}
	.login-window > div > .z-center {
		left: 0 !important;
		width: 100% !important;
	}
	.login-window .login-box {
		--login-mobile-gutter: 24px;
		width: min(100vw, 400px) !important;
	}
	.login-box-header {
		display: none;
	}
	.password-reset-box .login-box-header {
		display: block;
		height: auto;
		padding: var(--login-mobile-gutter) var(--login-mobile-gutter) 0;
	}
	.password-reset-box .login-box-header-txt {
		display: inline-block;
		padding: 0;
		font-size: var(--zk-typescale-title-large-size, 22px);
		font-weight: var(--zk-font-weight-semibold, 600);
	}
	.login-box-body,
	.login-box-footer {
		width: 100%;
		padding: 0 var(--login-mobile-gutter);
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
		width: 100%;
		text-align: left;
		padding: 0 !important;
	}
	.login-box-header-logo {
		padding: var(--zk-spacing-6, 24px) 0 var(--zk-spacing-2, 8px) !important;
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
	.login-box .login-field input.z-textbox,
	.login-box .login-field .z-combobox,
	.login-box .login-field .z-datebox {
		width: 100% !important;
		height: 44px;
		box-sizing: border-box;
	}
	.login-box .login-field input.z-textbox,
	.login-box .login-field .z-combobox-input,
	.login-box .login-field .z-datebox-input {
		font-size: var(--zk-mobile-font-size);
		padding: 0 var(--zk-spacing-3, 12px);
		background-color: var(--zk-color-surface);
	}
	.login-box .login-field input.z-textbox,
	.login-box .login-field .z-combobox,
	.login-box .login-field .z-datebox {
		border: 1px solid var(--zk-color-outline);
		border-radius: 6px;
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
	.login-box .login-field .z-datebox {
		display: flex;
	}
	.login-box .login-field .z-datebox-input {
		flex: 1;
		width: auto !important;
	}
	.login-box .login-field .z-datebox-button {
		flex: 0 0 32px;
	}
	.login-box-body td.login-label > .z-a {
		margin-bottom: 6px;
		font-size: var(--zk-typescale-body-medium-size);
	}
	.login-box .login-field.login-password-field input.z-textbox {
		padding-right: 44px;
	}
	.login-box .login-show-password.z-button {
		width: 40px;
		min-width: 40px;
		height: 40px;
		margin-left: -42px;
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
	/* full-width sign-in button, help stays as a square button beside it */
	.login-box-footer {
		height: auto;
		padding: var(--login-mobile-gutter);
	}
	.login-box-footer-pnl,
	.login-box-footer .confirm-panel-right,
	.login-box-footer .confirm-panel-right > .z-hlayout-inner {
		padding: 0 !important;
	}
	.login-box-footer .confirm-panel-left,
	.login-box-footer .confirm-panel-center {
		display: none;
	}
	.login-box-footer-pnl {
		margin: 0 !important;
	}
	.login-box-footer .confirm-panel-right {
		display: flex;
		gap: var(--zk-spacing-2, 8px);
		flex: 1;
		width: 100%;
	}
	.login-box-footer .confirm-panel-right > .z-hlayout-inner:first-child {
		flex: 1;
	}
	.login-box-footer .login-btn {
		height: 44px;
		min-width: 44px;
	}
	.login-box-footer .btn-ok.login-btn {
		width: 100%;
		font-size: var(--zk-typescale-label-large-size);
	}
}

/* Reset-password screens (ResetPasswordPanel, PasswordResetPanel): one labelled
   action, with "Back" as a text link below it */
.password-reset-box .login-box-footer .confirm-panel-right {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: var(--zk-spacing-1, 4px);
	width: 100%;
}
.password-reset-box .login-box-footer {
	height: auto;
	padding-bottom: var(--zk-spacing-6, 24px);
}
.password-reset-box .login-box-footer .confirm-panel,
.password-reset-box .login-box-footer-pnl {
	width: 100%;
}
.password-reset-box .login-box-footer .confirm-panel-right > .z-hlayout-inner {
	padding: 0;
}
.password-reset-box .login-box-footer .btn-ok.login-btn {
	min-width: 220px;
	height: 40px;
	font-size: var(--zk-typescale-label-large-size);
}
.password-reset-box .login-box-footer .btn-cancel.login-btn,
.mobile .password-reset-box .login-box-footer .btn-cancel.login-btn {
	background: transparent;
	color: var(--zk-color-primary);
	box-shadow: none;
	height: 36px;
	font-size: var(--zk-typescale-label-large-size) !important;
}
.password-reset-box .login-box-footer .btn-cancel.login-btn:hover {
	background: color-mix(in srgb, var(--zk-color-primary) 8%, transparent);
}
.password-reset-box .login-box-footer .btn-cancel.login-btn [class*="z-icon-"] {
	display: none;
}
@media screen and (max-width: 659px) {
	.password-reset-box .login-box-footer .confirm-panel-right {
		align-items: stretch;
	}
	.password-reset-box .login-box-footer .btn-ok.login-btn,
	.password-reset-box .login-box-footer .btn-cancel.login-btn {
		width: 100%;
	}
	.password-reset-box .login-box-footer .btn-ok.login-btn {
		height: 44px;
	}
	.password-reset-box .password-reset-message {
		display: block;
		text-align: left;
		color: var(--zk-text-secondary-color, rgba(0, 0, 0, .70));
	}
}
