*** Settings ***
Library           SeleniumLibrary    timeout=30s    implicit_wait=5s
Suite Setup       Open Browser    https://reg.up.ac.th/app/main    chrome
Suite Teardown    Close Browser

*** Variables ***
${grade_B}       B

*** Keywords ***
Calc_Grades
    Wait Until Element Is Visible    //*[@id="box-topmenu"]/ul/li[4]/ul/li[3]/a/b
    Click Element    //*[@id="box-topmenu"]/ul/li[4]/ul/li[3]/a/b

    Wait Until Element Is Visible    //*[@id="1"]/td[6]/select
    Click Element    //*[@id="1"]/td[6]/select

Choose_Grade
    [Arguments]      ${option_B}
    Click Element    //*[@id="1"]/td[6]/select/option[${option_B}]

Calc
    Click Element    xpath=//*[contains(text(), 'คำนวณ')]

*** Test Cases ***
Calculate Test
    Calc_Grades
    Choose_Grade    2
    Calc
    Wait Until Page Contains     ${grade_B}