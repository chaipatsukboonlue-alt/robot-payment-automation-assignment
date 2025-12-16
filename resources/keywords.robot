*** Settings ***
Library    SeleniumLibrary
Library    BuiltIn
Library    DateTime
Library    String
Library    OperatingSystem


*** Keywords ***
Open Application
    [Documentation]     เปิดเบราว์เซอร์เข้าหน้าล็อกอิน พร้อมตั้งค่า timeout
    ${options}=         Create List
    Run Keyword If      "${HEADLESS}"=="True"    Append To List    ${options}    headless
    Open Browser        ${BASE_URL}    ${BROWSER}    options=${options}
    Set Selenium Timeout    ${TIMEOUT}
    Maximize Browser Window

Login Flow
    [Documentation]     กรอก Username → Next → กรอก Password → Next → รอออกจากหน้าล็อกอิน
    Wait Until Element Is Visible      ${LOC_USERNAME_INPUT}    ${TIMEOUT}
    Input Text                         ${LOC_USERNAME_INPUT}    ${USERNAME}
    Wait Until Element Is Enabled      ${LOC_LOGIN_NEXT_BTN}    ${TIMEOUT}
    Click Element                      ${LOC_LOGIN_NEXT_BTN}
    Wait Until Element Is Visible      ${LOC_PASSWORD_INPUT}    ${TIMEOUT}
    Input Text                         ${LOC_PASSWORD_INPUT}    ${PASSWORD}
    Wait Until Element Is Enabled      ${LOC_PASSWORD_NEXT_BTN}    ${TIMEOUT}
    Click Element                      ${LOC_PASSWORD_NEXT_BTN}
    Wait Until Location Does Not Contain    /auth/login    ${TIMEOUT}

Ensure Navbar Expanded
    [Documentation]     ถ้า Nav Bar ถูกย่อ ให้คลิกปุ่ม expand แล้วรอให้เมนู Payment โผล่
    ${payment_visible}=    Run Keyword And Return Status
    ...                    Wait Until Page Contains Element    ${LOC_PAYMENT_MENU_BLOCK}    3s
    Run Keyword If    not ${payment_visible}    Wait Until Element Is Visible    ${LOC_NAVBAR_EXPAND_BTN}    ${TIMEOUT}
    Run Keyword If    not ${payment_visible}    Wait Until Element Is Enabled    ${LOC_NAVBAR_EXPAND_BTN}    ${TIMEOUT}
    Run Keyword If    not ${payment_visible}    Click Element    ${LOC_NAVBAR_EXPAND_BTN}
    ${after_expand}=    Run Keyword And Return Status
    ...                 Wait Until Page Contains Element    ${LOC_PAYMENT_MENU_BLOCK}    ${TIMEOUT}
    Run Keyword If    not ${after_expand}    Wait Until Page Contains Element    ${LOC_PAYMENT_MENU_ICON}    ${TIMEOUT}

Navigate To Create Payment Import
    [Documentation]     เปิดเมนู Payment → เลือก Create Payment Import File
    ${has_block}=    Run Keyword And Return Status    Wait Until Page Contains Element    ${LOC_PAYMENT_MENU_BLOCK}    5s
    Run Keyword If    ${has_block}    Click Element When Ready         ${LOC_PAYMENT_MENU_BLOCK}
    Run Keyword If    not ${has_block}    Click Element When Ready     ${LOC_PAYMENT_MENU_ICON}
    Wait Until Element Is Visible    ${LOC_CREATE_PAYMENT_IMPORT_SUB}    ${TIMEOUT}
    Wait Until Element Is Enabled    ${LOC_CREATE_PAYMENT_IMPORT_SUB}    ${TIMEOUT}
    Click Element                    ${LOC_CREATE_PAYMENT_IMPORT_SUB}

Click Element When Ready
    [Documentation]     รอ visible + enabled แล้วค่อยคลิก
    [Arguments]         ${locator}
    Wait Until Element Is Visible    ${locator}    ${TIMEOUT}
    Wait Until Element Is Enabled    ${locator}    ${TIMEOUT}
    Scroll Element Into View         ${locator}
    Click Element                    ${locator}

Navigate To Upload
    Select Frame    ${LOC_PAYMENT_IFRAME}
    Click Element    ${LOC_CREATE_NEW_FILE_BTN_ALT1}
    Click Element    ${LOC_UPLOAD_PAYMENT}
    Click button    ${LOC_CONFIRM_BTN}
    sleep    3s

Upload Success
    Choose File    //*[@id="input-file"]    C:/Users/PC/Downloads/CONVERT_CMS001.txt
    Click button    ${LOC_UPLOAD_NEXT_BTN}
    Wait Until Element Is Visible    ${LOC_TAX_ID}    ${TIMEOUT}
    Wait Until Element Is Enabled    ${LOC_TAX_ID}    ${TIMEOUT}
    Input Text    ${LOC_TAX_ID}    1234
    Click Element When Ready    ${LOC_DROPDOWN_DEBIT}
    Click Element    ${LOC_DEBIT_SELECT}      
    Click Element When Ready    ${LOC_DROPDOWN_PAYMENT}
    Click Element    ${LOC_PAYMENT_SELECT}

Manage Date
    Click Element    ${CALENDAR_BTN}
    Click Element When Ready    ${CURRENT_DATE}
    Click button    ${LOC_CONFIRM_UPLOAD}

Validate File Summary
    ${date}=    Get Text    ${VALIDATE_EFFECTIVE_DATE}
    Log To Console    Effective Date:${date}
    ${payment}=    Get Text    ${VALIDATE_DIRECT_DEBIT}
    Log To Console    Create Payment:${payment}      
    ${cells}=    Get WebElements    //td[@id='col_5']
    ${length}=    Get Length    ${cells}
    ${total}=    Set Variable    0.0
    FOR    ${cell}    IN    @{cells}
        ${raw}=    Get Text    ${cell}
        ${numtxt}=    Replace String Using Regexp    ${raw}    [^\\d.\\-]    ${EMPTY}
        Run Keyword If    '${numtxt}'==''
        ...    Fail    Amount text is empty in one of the cells: ${raw}
        ${value}=    Convert To Number    ${numtxt}
        ${total}=    Evaluate    ${total} + ${value}
    END
    Log To Console    Total amount = ${total}
    Log To Console    Transaction = ${length} 

Generate Success
    Click button    ${SELECT_ALL_TRANSACTIONS}
    Click button    ${GENERATE_BTN}

Delete Generated DDS Files
    [Documentation]    ลบไฟล์ DDS_*.txt และ log ผลลัพธ์
    ${files}=    List Files In Directory    ${DOWNLOAD_DIR}    DDS_*.txt
    Run Keyword If    ${files} == []    Log To Console    No DDS files found to delete.
    FOR    ${file}    IN    @{files}
        Log To Console    Deleting file: ${file}
        Run Keyword And Ignore Error    Remove File    ${DOWNLOAD_DIR}/${file}
    END
    Verify DDS Files Deleted

Verify DDS Files Deleted
    ${remaining}=    List Files In Directory    ${DOWNLOAD_DIR}    DDS_*.txt
    ${count}=    Get Length    ${remaining}
    Run Keyword If    ${count} == 0
    ...    Log To Console    All DDS files deleted successfully
    Run Keyword If    ${count} > 0
    ...    Fail    DDS files still exist after delete: ${remaining}

DDS Files Should Exist
    ${files}=    List Files In Directory    ${DOWNLOAD_DIR}    DDS_*.txt
    ${count}=    Get Length    ${files}
    Should Be True    ${count} > 0













