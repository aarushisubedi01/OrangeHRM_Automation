*** Variables ***
${USERNAME_INPUT}     xpath=//input[@name='username']
${PASSWORD_INPUT}     xpath=//input[@name='password']
${LOGIN_BUTTON}       xpath=//button[@type='submit']
${DASHBOARD_HEADER}   xpath=//h6[text()='Dashboard']
${ERROR_MESSAGE}      xpath=//p[contains(@class,'alert-content-text')]
${REQUIRED_FIELD_ERROR}  xpath=//span[text()='Required']
${FORGOT_PASSWORD_LINK}    xpath=//div[contains(@class,'orangehrm-login-form')]//p[contains(normalize-space(.),'Forgot your password?')]
${RESET_HEADING}           xpath=//h6[contains(@class,'orangehrm-forgot-password-title') and text()='Reset Password']
${LOGIN_FORM_CONTAINER}    xpath=//div[contains(@class,"orangehrm-login-form")]
${USER_DROPDOWN}    xpath=//span[@class='oxd-userdropdown-tab']
${LOGOUT_BUTTON}    xpath=//a[text()='Logout']

