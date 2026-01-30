*** Settings ***
Library     SeleniumLibrary
Library     JSONLibrary
Resource    ../Helper/common.robot
Resource    ../Pages/Login_Page.robot
Resource    ../Pages/Admin_User_Page.robot
Suite Setup     Open Browser To Login Page
Suite Teardown  Close Browser Session

*** Variables ***
${JSON_FILE}    ../Resources/Data/Admin_Users_Data.json

*** Test Cases ***

Add Users
    [Tags]    setup
    Login With Credentials    Admin    admin123
    Verify Login Success
    Go To Admin Module
    ${users}=    Load JSON From File    ${JSON_FILE}

    Add New User
    ...    ${users['user1']['role']}
    ...    ${users['user1']['employee']}
    ...    ${users['user1']['status']}
    ...    ${users['user1']['admin_username']}
    ...    ${users['user1']['admin_password']}
    Verify User Exists    ${users['user1']['admin_username']}

    Add New User
    ...    ${users['user2']['role']}
    ...    ${users['user2']['employee']}
    ...    ${users['user2']['status']}
    ...    ${users['user2']['admin_username']}
    ...    ${users['user2']['admin_password']}
    Verify User Exists    ${users['user2']['admin_username']}

Search Users
    [Tags]    search
    Login With Credentials    Admin    admin123
    Verify Login Success
    Go To Admin Module
    ${users}=    Load JSON From File    ${JSON_FILE}

    Search User By Username    ${users['user1']['admin_username']}
    Verify User Appears In Search Result    ${users['user1']['admin_username']}
    Click Button    ${ADMIN_RESET_BUTTON}

    Search User By Username    ${users['user2']['admin_username']}
    Verify User Appears In Search Result    ${users['user2']['admin_username']}

Delete One User
    [Tags]    delete
    Login With Credentials    Admin    admin123
    Verify Login Success
    Go To Admin Module
    ${users}=    Load JSON From File    ${JSON_FILE}

    Search User By Username    ${users['user1']['admin_username']}
    Verify User Appears In Search Result    ${users['user1']['admin_username']}
    Delete Searched User
    Verify User Deleted    ${users['user1']['admin_username']}

Edit One User
    [Tags]    edit
    Login With Credentials    Admin    admin123
    Verify Login Success
    Go To Admin Module
    ${users}=    Load JSON From File    ${JSON_FILE}

    Edit Existing User
    ...    ${users['user2']['admin_username']}          # old username to search
    ...    ${users['user1_updated']['role']}
    ...    ${users['user1_updated']['status']}**
    ...    ${users['user1_updated']['admin_username']}  # new username
    ...    ${users['user1_updated']['admin_password']}  # new password
