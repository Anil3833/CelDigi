*** Settings ***

Resource    ../../Some/Some_global_page/Some_global_elements.robot
Resource    ../../Some/manage_Some_setup.robot

*** Keywords ***
Translate page to ${language}
    Run Keyword If    ${language} == "English"
    ...    perform_translate_page_to_english
    ...    ELSE IF    ${language} == "简体中文(Chinese Simplified)"
    ...    perform_translate_page_to_chinese

#Used to translate page to English globally
perform_translate_page_to_english
    ${eletext}=    get_ele_text    ${translateBtn}
    IF    '${eletext}' != 'English'
        click_ele    ${translateBtn}
        click_ele    ${translateEnglishBtn}
    ELSE
        Log    Page is translated to English
    END

#Used to translate page to Chinese globally
perform_translate_page_to_chinese
    ${eletext}=    get_ele_text    ${translateBtn}
    IF    '${eletext}' != '简体中文(Chinese Simplified)'
        click_ele    ${translateBtn}
        click_ele    ${translateChineseBtn}
    ELSE
        Log    Page is translated to 简体中文(Chinese Simplified)
    END
