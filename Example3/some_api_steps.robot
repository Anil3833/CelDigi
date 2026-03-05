*** Settings ***
Documentation    Test Steps for Some api testing


Resource    ../Base/API_custom_keywords.robot
Resource    ../Some/Some_api_testdata.robot
Resource    ../Some/manage_Some_setup.robot
Resource    ../socgo/manage_socgo_login.robot


*** Keywords ***
perform login with wrong email
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qaSome.com","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qa@Some.com1","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qa@@Some.com","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qa!Some.com","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qa!Some.com","password": "${Some_pass}"}    400    ${NONE}
    compare_2_JSON    ${response}    ${td-API_VALIDATION_ERROR}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "qa1@Some.com","password": "${Some_pass}"}    401    ${NONE}
    compare_2_JSON    ${response}    ${td-UNAUTHORIZED}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "testing@Some.com","password": "${Some_pass}"}    406    ${NONE}
    compare_2_JSON    ${response}    ${td-EMAIL_VERIFICATION_REQUIRED_ERROR}

perform login with wrong password
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "${Some_email}","password": "Hello"}    401    ${NONE}
    compare_2_JSON    ${response}    ${td-UNAUTHORIZED-Password}
    ${response}=    perform_post    ${stg-Some-api}/auth/login    {"email": "${Some_email}","password": ""}    401    ${NONE}
    compare_2_JSON    ${response}    ${td-UNAUTHORIZED-Password}

check active user in Some with active status
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qa%40Some.com&status=ACTIVE    200    ${NONE}
    compare_2_JSON    ${response}    ${td-EXISTING_ACTIVE_USER}

check active user in Some with inactive status
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qa%40Some.com&status=INACTIVE    200    ${NONE}
    compare_2_JSON    ${response}    ${td-EMPTY_USER_RESPONSE}

check non-existing user in Some with active status
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qaa%40Some.com&status=ACTIVE    200    ${NONE}
    compare_2_JSON    ${response}    ${td-EMPTY_USER_RESPONSE}

check non-existing user in Some with inactive status
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qaa%40Some.com&status=INACTIVE    200    ${NONE}
    compare_2_JSON    ${response}    ${td-EMPTY_USER_RESPONSE}

search with existing ID
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qa%40Some.com&status=ACTIVE    200    ${NONE}
    ${id}=           get_value_from_JSON_convert_2_string    ${response}    $.items[0].id
    ${cleanid}=      remove_characters_from_string    ${id}    2    -2
    ${response1}=    perform_get    ${stg-Some-api}/user/${cleanid}    200        ${NONE}
    log    ${response1}
    compare_2_JSON    ${response1}    ${td-QASome_DETAILS}

search with non-existing ID
    ${response}=    perform_get    ${stg-Some-api}/user/list?per_page=10&current_page=1&email=qa%40Some.com&status=ACTIVE    200    ${NONE}
    ${id}=           get_value_from_JSON_convert_2_string    ${response}    $.items[0].id
    ${cleanid}=      remove_characters_from_string    ${id}    2    -2
    ${response1}=    perform_get    ${stg-Some-api}/user/11111111-1111-1111-1111-111111111111    404        ${NONE}
    log    ${response1}
    compare_2_JSON    ${response1}    ${td-INVALID_USER_ID}