*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}        chrome
${URL}            https://www.google.com
${SEARCH_TERM}    Robot Framework tutorial

*** Test Cases ***
Search On Google
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name:q    timeout=10s
    Input Text    name:q    ${SEARCH_TERM}
    Press Keys    name:q    ENTER
    Wait Until Element Is Visible    id=search    timeout=10s
    Close Browser
