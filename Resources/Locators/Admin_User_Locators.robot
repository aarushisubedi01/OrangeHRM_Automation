*** Variables ***
${ADMIN_MENU}           xpath=//span[text()='Admin']
${ADD_BUTTON}           xpath=//button[normalize-space()='Add']
${SAVE_BUTTON}          xpath=//button[normalize-space()='Save']

${USER_ROLE_DROPDOWN}   xpath=//label[text()='User Role']/ancestor::div[contains(@class,'oxd-input-group')]//div[contains(@class,'oxd-select-text-input')]
${EMPLOYEE_NAME_INPUT}  xpath=//input[@placeholder='Type for hints...']
${STATUS_DROPDOWN}     xpath=//label[text()='Status']/ancestor::div[contains(@class,'oxd-input-group')]//div[contains(@class,'oxd-select-text-input')]
${ADMIN_USERNAME_INPUT}      xpath=//label[text()='Username']/ancestor::div[contains(@class,'oxd-input-group')]//input
${ADMIN_PASSWORD_INPUT}      xpath=//label[text()='Password']/ancestor::div[contains(@class,'oxd-input-group')]//input
${ADMIN_CONFIRM_PASSWORD}    xpath=//label[text()='Confirm Password']/ancestor::div[contains(@class,'oxd-input-group')]//input
${USER_TABLE}           xpath=//div[@class='oxd-table-body']
${ADMIN_SEARCH_USERNAME_INPUT}    xpath=//label[text()='Username']/ancestor::div[contains(@class,'oxd-input-group')]//input
${ADMIN_SEARCH_BUTTON}            xpath=//button[normalize-space()='Search']
${ADMIN_RESET_BUTTON}             xpath=//button[normalize-space()='Reset']
${ADMIN_DELETE_ICON}        xpath=//div[@class='oxd-table-body']//i[contains(@class,'bi-trash')]
${ADMIN_CONFIRM_DELETE}    xpath=//button[contains(@class,'orangehrm-button-margin') and contains(.,'Yes, Delete')]
${ADMIN_NO_RECORDS_TEXT}   xpath=//span[text()='No Records Found']
${ADMIN_EDIT_ICON}           xpath=//div[@class='oxd-table-body']//i[contains(@class,'bi-pencil')]
${ADMIN_EMPLOYEE_INPUT}     xpath=//label[text()='Employee Name']/ancestor::div[contains(@class,'oxd-input-group')]//input
${CHANGE_PASSWORD_CHECKBOX}    xpath=//div[contains(@class,'oxd-checkbox-wrapper')]//input[@type='checkbox']
