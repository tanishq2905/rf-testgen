*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}        chrome
${URL}            https://the-internet.herokuapp.com/login
${USERNAME}       tomsmith
${PASSWORD}       SuperSecretPassword!

*** Test Cases ***
Login Test
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Enter Credentials    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Close Browser

*** Keywords ***
Enter Credentials
    [Arguments]    ${user}    ${pwd}
    Wait Until Element Is Visible    id=username    timeout=10s
    Input Text    id=username    ${user}
    Input Text    id=password    ${pwd}
    Click Button    css=button[type='submit']

Verify Login Success
    Wait Until Element Is Visible    css=.flash.success    timeout=10s
    Element Should Contain    css=.flash.success    You logged into a secure area!
