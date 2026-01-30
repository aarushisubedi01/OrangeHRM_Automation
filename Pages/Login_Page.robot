*** Settings ***
Library    SeleniumLibrary
Library    JSONLibrary
Resource   ../Resources/Locators/Login_Locators.robot

*** Keywords ***
Load Login DDT Data
    ${data}=    Load JSON From File    ../Resources/Data/Login_DDT_data.json
    Set Suite Variable    ${LOGIN_DDT_DATA}    ${data}

Enter Username
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${USERNAME_INPUT}    15s
    Input Text    ${USERNAME_INPUT}    ${username}

Enter Password
    [Arguments]    ${password}
    Input Text    ${PASSWORD_INPUT}    ${password}

Click Login Button
    Click Button    ${LOGIN_BUTTON}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

Verify Login Success
    Wait Until Element Is Visible    ${DASHBOARD_HEADER}    15s

Verify Login Failure
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    15s

Verify Required Field Error
    Wait Until Element Is Visible    ${REQUIRED_FIELD_ERROR}    10s

Verify Password Is Masked
    [Documentation]    Checks that the password field is masked (type="password")
    ${type}=    Get Element Attribute    ${PASSWORD_INPUT}    type
    Should Be Equal    ${type}    password

Click Forgot Password
    [Documentation]    Clicks "Forgot your password?" link
    Wait Until Element Is Visible    ${FORGOT_PASSWORD_LINK}    15s
    Click Element    ${FORGOT_PASSWORD_LINK}

Verify Reset Password Page
    [Documentation]    Verifies that the Reset Password page is displayed
    Wait Until Element Is Visible    ${RESET_HEADING}    10s

Open User Dropdown
    Click Element    ${USER_DROPDOWN}

Click Logout
    Open User Dropdown
    Click Element    ${LOGOUT_BUTTON}

Verify Logout Successful
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s
