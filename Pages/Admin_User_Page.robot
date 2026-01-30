*** Settings ***
Library    SeleniumLibrary
Resource   ../Resources/Locators/Admin_User_Locators.robot

*** Keywords ***
Go To Admin Module
    Wait Until Element Is Visible    ${ADMIN_MENU}    15s
    Click Element    ${ADMIN_MENU}

Click Add User
    Wait Until Element Is Visible    ${ADD_BUTTON}    10s
    Click Element    ${ADD_BUTTON}

Select User Role
    [Arguments]    ${role}
    Wait Until Element Is Visible    ${USER_ROLE_DROPDOWN}    10s
    Click Element    ${USER_ROLE_DROPDOWN}
    Wait Until Element Is Visible    xpath=//div[@role='listbox']//span[text()='${role}']    10s
    Click Element    xpath=//div[@role='listbox']//span[text()='${role}']

Select Status
    [Arguments]    ${status}
    Click Element    ${STATUS_DROPDOWN}
    Click Element    xpath=//span[text()='${status}']

Enter Employee Name
    [Arguments]    ${employee}
    Input Text    ${EMPLOYEE_NAME_INPUT}    ${employee}
    Wait Until Element Is Visible    xpath=//span[contains(text(),'${employee}')]    10s
    Click Element    xpath=//span[contains(text(),'${employee}')]

Add New User
    [Arguments]    ${role}    ${employee}    ${status}    ${admin_username}    ${admin_password}
    Click Add User
    Select User Role    ${role}
    Enter Employee Name    ${employee}
    Select Status    ${status}
    Input Text    ${ADMIN_USERNAME_INPUT}    ${admin_username}
    Input Text    ${ADMIN_PASSWORD_INPUT}    ${admin_password}
    Input Text    ${ADMIN_CONFIRM_PASSWORD}    ${admin_password}
    Click Button    ${SAVE_BUTTON}

Verify User Exists
    [Arguments]    ${admin_username}
    Wait Until Element Is Visible    xpath=//div[@class='oxd-table-body']//div[text()='${admin_username}']    15s

Search User By Username
    [Arguments]    ${admin_username}
    Wait Until Element Is Visible    ${ADMIN_SEARCH_USERNAME_INPUT}    10s
    Clear Element Text               ${ADMIN_SEARCH_USERNAME_INPUT}
    Input Text                       ${ADMIN_SEARCH_USERNAME_INPUT}    ${admin_username}
    Click Button                     ${ADMIN_SEARCH_BUTTON}

Verify User Appears In Search Result
    [Arguments]    ${admin_username}
    Wait Until Element Is Visible    xpath=//div[@class='oxd-table-body']//div[text()='${admin_username}']    10s

Delete Searched User
    Wait Until Element Is Visible    ${ADMIN_DELETE_ICON}    10s
    Click Element    ${ADMIN_DELETE_ICON}
    Wait Until Element Is Visible    ${ADMIN_CONFIRM_DELETE}    10s
    Click Button    ${ADMIN_CONFIRM_DELETE}

Verify User Deleted
    [Arguments]    ${admin_username}
    Wait Until Element Is Visible    ${ADMIN_NO_RECORDS_TEXT}    10s

Click Edit User
    Wait Until Element Is Visible    ${ADMIN_EDIT_ICON}    10s
    Click Element    ${ADMIN_EDIT_ICON}

Click Change Password Checkbox
    [Documentation]    Clicks the "Change Password" checkbox to reveal password fields
    Wait Until Element Is Visible   ${CHANGE_PASSWORD_CHECKBOX}    15s
    Scroll Element Into View      ${CHANGE_PASSWORD_CHECKBOX}
    ${checked}=    Get Element Attribute    ${CHANGE_PASSWORD_CHECKBOX}    checked
    Run Keyword Unless    '${checked}'=='true'    Click Element    ${CHANGE_PASSWORD_CHECKBOX}
    Wait Until Element Is Visible    ${ADMIN_PASSWORD_INPUT}    10s
    Wait Until Element Is Visible    ${ADMIN_CONFIRM_PASSWORD}    10s

Update User Details
    [Arguments]    ${role}    ${status}    ${admin_username}    ${admin_password}
    Select User Role       ${role}
    Select Status          ${status}
    Input Text             ${ADMIN_USERNAME_INPUT}    ${admin_username}

    Click Change Password Checkbox

    Input Text             ${ADMIN_PASSWORD_INPUT}    ${admin_password}
    Input Text             ${ADMIN_CONFIRM_PASSWORD}  ${admin_password}

    Click Button           ${SAVE_BUTTON}

Edit Existing User
    [Arguments]    ${search_username}    ${role}   ${status}    ${admin_username}    ${admin_password}
    Search User By Username    ${search_username}
    Verify User Appears In Search Result    ${search_username}
    Click Edit User
    Update User Details
    ...    ${role}      ${status}    ${admin_username}    ${admin_password}
    Search User By Username    ${admin_username}
    Verify User Appears In Search Result    ${admin_username}
