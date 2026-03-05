*** Settings ***
Documentation    Manage setup for Kelly


Library     ../Example2/sendTGStepStep.py
Library     DatabaseLibrary
Library     OperatingSystem
Library     JSONLibrary
Library     RPA.Tables    AS    TAB
Library     DateTime
Library     Process
Resource    ../Base/STRING_custom_keywords.robot
Resource    ../Base/API_custom_keywords.robot
Resource    ../Base/WEB_custom_keywords.robot
Resource    ../Base/Low_Level_Keyword.robot
Resource    ../Example2/example2_elements.robot
Resource    ../Example2/example2_steps.robot


*** Variables ***
${scrmSeshString}    some_session_string
${pwrShellfile}      ${CURDIR}\\sendscreenshot.ps1
${S3}                s3:LinkToS3Bucket

*** Keywords ***
manage_example2_browser
    [Arguments]    ${env}
    handle_chrome_execution
    Maximize Browser Window
    Set Selenium Speed            0.5 seconds
    Set Selenium Implicit Wait    5
    Set Screenshot Directory      ${CURDIR}\\screenshots
    Navigate to    '${env}'

setup_and_cleaning
    [Arguments]    ${user}
    login_into_system    ${user}
    close_system_notification_pop_up

login_into_scrm
    [Arguments]    ${user}
    Wait Until Page Contains Element    ${LoginTxtbox}    timeout=20s
    Run Keyword If    '${user}' == 'person1'    perform_person1_login

perform_person1_login
    key_in    ${LoginTxtbox}    ${person1-username}
    key_in    ${PassTxtbox}     ${person1-password}
    Execute JavaScript    document.querySelector("input[type='checkbox']").click()
    click_ele    ${LoginBtn}
    Wait Until Keyword Succeeds    10 times    5s    wait_window_count_2
    ${names}=    Get Window Handles
    Switch Window    ${names}[1]

wait_window_count_2
    ${windows}=    Get Window Handles
    Length Should Be    ${windows}    2