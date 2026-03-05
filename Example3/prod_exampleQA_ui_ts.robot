*** Settings ***
Documentation    Test Suite for some system


Resource    ../Some/manage_some_setup.robot


Suite Setup       Initialize Browser
Suite Teardown    Close Browser


*** Test Cases ***
TC0001 - Able to login
    [Tags]    C2717
    Login into Some
    Some Login successful
    Logout from Some

TC0002 - Able to view password on login page
    [Tags]    C2718
    Navigate to Some Production Login page
    Click on eye icon beside password

TC0003 - Able to translate Login page
    [Tags]    C2719
     Navigate to Some Production Login page
    Translate page to "简体中文(Chinese Simplified)"
    Translate page to "English"

TC0004 - Register text fields validity
    [Tags]    C2720
    Navigate to Some Production Login page
    Click register button
    Leave text fields empty
    Verify registration empty field error message  
    Key in more than 25 characters in Registration textbox
    Verify registration max field error message
    Key in numbers and special characters in registration textbox
    Verify registration num field error message
    Key in invalid email in textbox
    Verify email field error message
    
TC0005 - Able to view Terms of Use
    [Tags]    C2722
    Navigate to     'Some Staging'
    Click register button
    Click on Some's Terms of Use & Privacy Policy

TC0006 - Able to translate Register page
    [Tags]    C2719
     Navigate to Some Production Login page
    Click register button
    Translate page to "简体中文(Chinese Simplified)"
    Translate page to "English"

TC0007 - Login error message
    [Tags]    C723
     Navigate to Some Production Login page
    Wrong email with correct password
    Correct email with wrong password

