*** Settings ***
Documentation    Test Suite for UMS system


Resource    ../UMS/manage_ums_setup.robot


Suite Setup       Initialize Browser
#  Test Teardown     Custom UMS Teardown Keyword
Suite Teardown    Close Browser


*** Test Cases ***
TC0001 - Able to logins
    [Tags]    C2717
    #Login into UMS
    UMS Login successful
    # Logout from UMS

TC0002 - Able to view password
    [Tags]    C2718
    Navigate to UMS Production Login page
    Click on eye icon beside password

TC0003 - Able to translate Login page
    [Tags]    C2719
     Navigate to UMS Production Login page
    Translate page to "简体中文(Chinese Simplified)"
    Translate page to "English"

TC0004 - Register text fields validity
    [Tags]    C2720
     Navigate to UMS Production Login page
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
    Navigate to     'UMS Staging'
    Click register button
    Click on HiSeven's Terms of Use & Privacy Policy

TC0006 - Able to translate Register page
    [Tags]    C2719
     Navigate to UMS Production Login page
    Click register button
    Translate page to "简体中文(Chinese Simplified)"
    Translate page to "English"

TC0007 - Login error message
    [Tags]    C723
     Navigate to UMS Production Login page
    Wrong email with correct password
    Correct email with wrong password

