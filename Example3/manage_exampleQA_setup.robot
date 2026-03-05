*** Settings ***
Documentation       Refer to Documentation folder for .md file


Resource    ../DONOTPUSH/SensitiveData.robot
Resource    ../Base/API_custom_keywords.robot
Resource    ../Base/STRING_custom_keywords.robot
Resource    ../Base/WEB_custom_keywords.robot
Resource    ../Base/Low_Level_Keyword.robot
Resource    ../UMS/ums_dashboard_page/ums_dashboard_element.robot
Resource    ../UMS/ums_login_page/ums_login_page_steps.robot
Resource    ../UMS/ums_global_page/ums_global_steps.robot
Resource    ../UMS/ums_testdata.robot


*** Keywords ***
manage_ums_browser
    Initialize Browser

Login into UMS Staging
    Navigate to    'UMS Staging'
    key_in    ${emailTxtBox}       ${ums_email}
    key_in    ${passwordTxtBox}    ${ums_pass}
    Click Login button

Custom UMS Teardown Keyword
    #Run Keyword If Test Failed    test_failed_handling
    Run Keyword If Test Passed    conditional_ums_url_checking

conditional_ums_url_checking
    ${url}=    get_page_url
    Run Keyword If    '${url}' == 'https://accounts-staging.hiseven.com/login' or '${url}' == 'https://accounts-staging.hiseven.com/register'    Pass Execution    message=SKIP UMS LOGOUT. PAGE IS ON LOGIN/REGISTER PAGE
    ...    ELSE    Logout From UMS

Logout From UMS
    # click_ele    ${profileBtn}
    click_ele    ${logoutBtn}

get_ums_access_token
    ${ums_login_resp}=    perform_post    ${stg-ums-api}/auth/login    ${umsloginpayload}    200    ${NONE}
    ${fullToken}=    get_value_from_JSON_convert_2_string    ${ums_login_resp}    [access_token]
    ${cleanToken}=     remove_characters_from_string    ${fullToken}    2    -2
    RETURN    ${cleanToken}