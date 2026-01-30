*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    chrome
${BASE_URL}   https://opensource-demo.orangehrmlive.com/web/index.php/auth/login

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    10s

Close Browser Session
    Close Browser

Reset Session And Go To Login Page
    Delete All Cookies
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    xpath=//input[@name='username']    15s
