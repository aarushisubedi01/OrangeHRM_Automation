*** Settings ***
Resource    ../Helper/common.robot
Resource    ../Pages/Login_Page.robot

Suite Setup     Open Browser To Login Page
Suite Teardown  Close Browser Session
Test Setup      Load Login Data

*** Test Cases ***
Valid User Should Login Successfully
    Login With Valid User
    Verify Dashboard Is Visible
