*** Settings ***
Library     Collections
Resource    ../Helper/common.robot
Resource    ../Pages/Login_Page.robot

Suite Setup     Open Browser To Login Page
Suite Teardown  Close Browser Session
Test Setup      Prepare Login Test

*** Test Cases ***
Valid Login
    Run Login Scenario    valid_login

Invalid Username
    Run Login Scenario    invalid_username

Invalid Password
    Run Login Scenario    invalid_password

Empty Username Field
    Run Login Scenario    empty_username

Empty Password Field
    Run Login Scenario    empty_password

Password Field Should Be Masked
    Verify Password Is Masked

Forgot Password Flow
    Prepare Login Test
    Click Forgot Password
    Verify Reset Password Page
Successful Logout
    Login With Credentials
    ...    ${LOGIN_DDT_DATA['valid_login']['username']}
    ...    ${LOGIN_DDT_DATA['valid_login']['password']}
    Verify Login Success
    Click Logout
    Verify Logout Successful
*** Keywords ***
Prepare Login Test
    Load Login DDT Data
    Reset Session And Go To Login Page

Run Login Scenario
    [Arguments]    ${scenario}
    ${data}=    Get From Dictionary    ${LOGIN_DDT_DATA}    ${scenario}
    Login With Credentials
    ...    ${data['username']}
    ...    ${data['password']}

    Run Keyword If    '${data['expected']}' == 'success'
    ...    Verify Login Success
    ...    ELSE IF    '${data['expected']}' == 'error_banner'
    ...    Verify Login Failure
    ...    ELSE IF    '${data['expected']}' == 'required_field'
    ...    Verify Required Field Error
