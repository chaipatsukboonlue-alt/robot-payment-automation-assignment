*** Settings ***
Library           SeleniumLibrary
Resource          ../../resources/variables.robot
Resource          ../../resources/locators.robot
Resource          ../../resources/keywords.robot

Suite Setup       Open Application
Suite Teardown    Close Browser
Test Teardown    Run Keywords
...    Run Keyword If    '${TEST STATUS}' == 'FAIL'    Capture Failure Artifacts
...    AND    Delete Generated DDS Files


*** Keywords ***
Capture Failure Artifacts
    [Documentation]     เก็บหลักฐานเวลา test ล้มเหลว
    Log Source
    Capture Page Screenshot

*** Test Cases ***
Login And Open Create New File
    Login Flow
    Ensure Navbar Expanded
    Navigate To Create Payment Import
    Sleep    3s
    Navigate To Upload
    Upload Success    
    Manage Date
    Validate File Summary
    Generate Success
    sleep    5s
    