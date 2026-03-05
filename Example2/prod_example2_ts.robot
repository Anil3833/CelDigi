*** Settings ***
Documentation    Test Suite for Kelly


Resource    ../Example2/manage_example2    _setup.robot


*** Test Cases ***
TC0001 - Execute Screenshot for person1 Account
    [Tags]   KellySCRM
    manage_example2_browser    Scrm Prod
    ${DATE}=    Get Today Date
    setup_and_cleaning    Kelly
    ${SS1}=     Capture Some Screenshot    ${DATE}    Person1
    ${PATH}=    Create List    ${SS1}
    Send Screenshots to Telegram    ${PATH}    person1    -1111122222
    Close Browser


TC0003 - Some Statistics
    Connect to Example Dashboard DB
    ${usernames}=    Some Statistics - Get Usernames
    Connect to TGBOT Dashboard DB
    ${Data}=     Some Statistics - Perform Query    ${usernames}
    ${Table}=    Some Statistics - Data sorting and Table creation    @{Data}
    ${json}    ${good}    ${bad}=     Some Statistics - JSON file creation    ${Table}
    Upload File to S3    ${json}    ${S3}
    manage_scrm_browser    businessStatistics
    ${SS}=    Business Statistics - Table Screenshot
    Send Business Statistics to Telegram    ${SS}    ${good}    ${bad}    -111111111