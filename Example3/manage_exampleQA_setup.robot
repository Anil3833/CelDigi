*** Settings ***
Documentation       Refer to Documentation folder for .md file


Resource    ../DONOTPUSH/SensitiveData.robot
Resource    ../Base/API_custom_keywords.robot
Resource    ../Base/STRING_custom_keywords.robot
Resource    ../Base/WEB_custom_keywords.robot
Resource    ../Base/Low_Level_Keyword.robot
Resource    ../Some/Some_dashboard_page/Some_dashboard_element.robot
Resource    ../Some/Some_login_page/Some_login_page_steps.robot
Resource    ../Some/Some_global_page/Some_global_steps.robot
Resource    ../Some/Some_testdata.robot


*** Keywords ***
manage_Some_browser
    Initialize Browser

Login into Some Staging
    Navigate to    'Some Staging'
    key_in    ${emailTxtBox}       ${Some_email}
    key_in    ${passwordTxtBox}    ${Some_pass}
    Click Login button

Custom Some Teardown Keyword
    #Run Keyword If Test Failed    test_failed_handling
    Run Keyword If Test Passed    conditional_Some_url_checking

conditional_Some_url_checking
    ${url}=    get_page_url
    Run Keyword If    '${url}' == 'https://accounts-staging.Some.com/login' or '${url}' == 'https://accounts-staging.Some.com/register'    Pass Execution    message=SKIP Some LOGOUT. PAGE IS ON LOGIN/REGISTER PAGE
    ...    ELSE    Logout From Some

Logout From Some
    # click_ele    ${profileBtn}
    click_ele    ${logoutBtn}

get_Some_access_token
    ${Some_login_resp}=    perform_post    ${stg-Some-api}/auth/login    ${Someloginpayload}    200    ${NONE}
    ${fullToken}=    get_value_from_JSON_convert_2_string    ${Some_login_resp}    [access_token]
    ${cleanToken}=     remove_characters_from_string    ${fullToken}    2    -2
    RETURN    ${cleanToken}