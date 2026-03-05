*** Settings ***
Documentation    Test Suite to get details from web and write to csv file

Resource    ../Base/Low_Level_Keyword.robot

Resource    ../Base/WEB_custom_keywords.robot

Library     re
Library     Collections



*** Keywords ***
manage_browser
    Initialize Browser    # Keyword to initialize the browser, defined ../Base/Low_Level_Keyword.robot
    Go To    https://somewebsite.com

clean_company_name
    [Arguments]    ${company_name}
    ${result}=    Evaluate    '''${company_name}'''.partition('(')[0].strip()
    RETURN    ${result}

select_2nd_tab_window
    ${names}=    Get Window Handles
    Switch Window    ${names}[1]

get_name
    ${name}=    get_ele_text    (//pre)[6]
    RETURN    ${name}

get_email
    ${email}=    get_ele_text    (//pre)[4]
    RETURN    ${email}

get_num
    ${number}=    get_ele_text    (//pre)[2]
    RETURN    ${number}

Write Header To Csv
    [Arguments]    ${csv_file}    @{header}
    # Overwrites/creates CSV file and writes header using Python csv.writer for robust quoting (UTF-8)
    Evaluate    __import__("csv").writer(open(r"""${csv_file}""","w",newline="",encoding="utf-8")).writerow(${header})

Append Row To Csv
    [Arguments]    ${csv_file}    @{row}
    # Appends a single row as CSV using Python csv.writer (UTF-8)
    Evaluate    __import__("csv").writer(open(r"""${csv_file}""","a",newline="",encoding="utf-8")).writerow(${row})

*** Test Cases ***
Get Emails
    manage_browser
    ${csv_file}=    Set Variable    output.csv
    ${header}=    Create List    Clean Name    Name    Email    Number
    Write Header To Csv    ${csv_file}    @{header}
    ${count}=    Get Element Count    //div[@class="portfolio"]
    FOR    ${counter}    IN RANGE    1    ${count}+1
        ${comp_name}=    get_ele_text    //div[@class="portfolio"][${counter}]
        ${clean_name}=   clean_company_name    ${comp_name}
        click_ele    //div[@class="portfolio"][${counter}]
        select_2nd_tab_window
        ${name}=    get_name
        ${email}=    get_email
        ${number}=    get_num
        ${row}=    Create List    ${clean_name}    ${name}    ${email}    ${number}
        Append Row To Csv    ${csv_file}    @{row}
        ${handles}=    Get Window Handles
        Close Window
        Switch Window    ${handles}[0]
    END