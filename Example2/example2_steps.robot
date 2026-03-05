*** Settings ***
Documentation    Manage steps to capture screenshots of tables, create JSON files, and send them to Telegram groups.


Resource    ../Example2/manage_this_setup.robot


*** Keywords ***
Get Today Date
    ${DATE}=    Get Current Date    result_format=%d%m%y
    RETURN    ${DATE}

Capture some Screenshot
    [Arguments]    ${DATE}    ${name}
    ${filename}=    Set Variable    ${name}-${DATE}-example.jpg
    Set page zoom level    65
    click_ele    ${scrmYesterdayTab}
    Wait Until Element Is Not Visible    ${example}    timeout=15s
    manage_normal_ele    ${scrmOVStatsSS}
    ${path}=    Capture Element Screenshot    ${element}    ${filename}
    RETURN    ${path}

Send Screenshots to Telegram
    [Arguments]    ${Screenshots}    ${sendAS}    ${tg_group_ID}
    ${YESTERDAY}=    Evaluate    (datetime.date.today() - datetime.timedelta(days=1)).strftime('%m.%d')    modules=datetime
    Run Keyword If    '${sendAS}' == 'Person1'
    ...    send_SS_as_Person1    ${Screenshots}    ${YESTERDAY}    ${tg_group_ID}
    # Add another Person if needed
    #...  ELSE IF    '${sendAS}' == 'Person2'    

send_SS_as_Person1
    [Arguments]    ${Screenshots}    ${YESTERDAY}    ${tg_group_ID}
    run_send_group_message    ${TGsessionString}    ${YESTERDAY}    ${Screenshots}


Set page zoom level
    [Arguments]    ${percentage}
    Execute Javascript  document.body.style.zoom='${percentage}%'


#Table Screenshot steps
Connect to Example Dashboard DB
    Connect To Database
    ...    db_module=pymysql
    ...    db_name=someDatabase
    ...    db_user=someUser
    ...    db_password=somePassword
    ...    db_host=someHost
    ...    db_port=somePortNumber

get_yesterday_datetime_for_query
    ${yesterday}=    Get Current Date    result_format=%Y-%m-%d    increment=-1 days
    ${start}=        Set Variable    ${yesterday} 00:00:01
    ${end}=          Set Variable    ${yesterday} 23:59:59
    RETURN    ${start}    ${end}


# Some Statistics Steps
Some Statistics - Get Usernames
    ${start_time}    ${end_time}=    get_yesterday_datetime_for_query
    ${data}=    Query    SELECT sdd.value1 AS full_name, sdd.label AS some_label     FROM sys_dictionary_details AS sdd INNER JOIN sys_dictionaries sd ON sd.id = sdd.sys_dictionary_id WHERE sd.type = 'account' AND sdd.status = 1
    Disconnect From Database
    RETURN    ${data}

Some Statistics - Perform Query
    [Arguments]    ${usernames}
    ${list}=     Create List
    Connect to Example Dashboard DB
    ${start_time}    ${end_time}=    get_yesterday_datetime_for_query
    FOR    ${row}    IN    @{usernames}
        ${name}=     Set Variable        ${row[0]}
        ${ID}=       Set Variable        ${row[1]}
        ${query}=    Set Variable    CALL someQuery('${start_time}' , '${end_time}' , '${ID}' , '${name}')
        ${data}=     Query    ${query}
        Log    ${data}
        ${length}=  Get Length    ${data}
        Run Keyword If    ${length} > 0    Append To List    ${list}    ${data}
    END
    RETURN    ${list}

Some Statistics - Data sorting and Table creation
    [Arguments]    @{Data}
    ${headers}      Create List    name    some_label    some_column    some_value    some_column2    some_column3    #Add columns as required
    ${rows_list}    Create List
    FOR    ${row}    IN    @{Data}
        ${columns}=    Set Variable    ${row}[0]
        ${name}=      Set Variable    ${columns}[0]
        IF    "spare" not in "${name}" and "Spare" not in "${name}" and "everyone" not in "${name}"
            ${row_list}=    Create List
            FOR    ${item}    IN    @{columns}
                Append To List    ${row_list}    ${item}
            END
            Append To List    ${rows_list}    ${row_list}
        END
    END
    ${created_table}=    TAB.Create Table    data=${rows_list}    columns=${headers}
    TAB.Sort Table By Column    table=${created_table}    column=6    ascending=${False}
    RETURN    ${created_table}

Some Statistics - JSON file creation
    [Arguments]    ${Table}
    ${this0}=    TAB.Get Table Column    table=${Table}    column=0
    ${this1}=    TAB.Get Table Column    table=${Table}    column=1
    ${this2}=    TAB.Get Table Column    table=${Table}    column=2
    ${this3}=    TAB.Get Table Column    table=${Table}    column=3
    ${this4}=    TAB.Get Table Column    table=${Table}    column=4
    ${this5}=    TAB.Get Table Column    table=${Table}    column=5
    ${this6}=    TAB.Get Table Column    table=${Table}    column=6
    ${this7}=    TAB.Get Table Column    table=${Table}    column=7
    ${this8}=    TAB.Get Table Column    table=${Table}    column=8
    ${this9}=    TAB.Get Table Column    table=${Table}    column=9
    ${rows}      Create List
    ${length}    Get Length    ${this0}
    ${good}      Set Variable    0
    ${bad}       Set Variable    0

    FOR    ${index}    IN RANGE    ${length}
        ${name}    Set Variable    ${this0}[${index}]
        IF    '${name}' == 'RoooboootFrameework'
            ${name}    Set Variable    RobotFramework
        END

        ${good}    Evaluate    ${good} + ${this6}[${index}]
        ${bad}     Evaluate    ${bad} + ${this7}[${index}]

        ${row}    Create List    ${name}    ${this1}[${index}]    ${this2}[${index}]    ${this3}[${index}]    ${this4}[${index}]    ${this5}[${index}]    ${this6}[${index}]    ${this7}[${index}]    ${this8}[${index}]    ${this9}[${index}]
        Append To List    ${rows}    ${row}
    END

    ${json_data}=    Convert JSON To String    ${rows}
    ${username}=     Get Environment Variable    USERNAME
    ${path}=         Set Variable    C:\\Users\\${username}\\something\\folder\\name\\data\\
    Create File      ${path}businessstatistics.json    ${json_data}
    ${json_path}=    Set Variable    ${path}somestatistics.json
    RETURN    ${json_path}    ${good}    ${bad}

Upload File to S3
    [Arguments]    ${localFile}    ${s3Path}
    ${command}     Set Variable    aws s3 cp "${localFile}" "${s3Path}"
    Run Process    powershell.exe    -Command    ${command}

Some Statistics - Table Screenshot
    ${DATE}=       Get Today Date
    ${f_name}=     Set Variable    ${DATE}-Business Statistics.jpg
    manage_normal_ele    ${htmlTable}
    ${path}=       Capture Element Screenshot    ${htmlTable}    ${f_name}
    Close Browser
    RETURN    ${path}

Send Some Statistics to Telegram
    [Arguments]    ${Screenshot}    ${good}    ${bad}    ${group_ID}
    send_review    ${Screenshot}    ${good}    ${group_ID}

send_review
    [Arguments]    ${Screenshot}    ${good}    ${bad}    ${group_ID}
    ${YESTERDAY}=    Evaluate    (datetime.date.today() - datetime.timedelta(days=1)).strftime('%m.%d')    modules=datetime
    run_send_group_message    ${tgSeshString}    ${group_ID}    ${YESTERDAY}-${good}-${bad}个。   ${Screenshot}