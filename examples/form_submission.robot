*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}        chrome
${URL}            https://demoqa.com/text-box
${FULL_NAME}      Test User
${EMAIL}          test@example.com
${ADDRESS}        123 Test Street, Bengaluru

*** Test Cases ***
Form Submission Test
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Fill Form
    Submit And Verify
    Close Browser

*** Keywords ***
Fill Form
    Wait Until Element Is Visible    id=userName    timeout=10s
    Input Text    id=userName       ${FULL_NAME}
    Input Text    id=userEmail      ${EMAIL}
    Input Text    id=currentAddress    ${ADDRESS}

Submit And Verify
    Click Button    id=submit
    Wait Until Element Is Visible    id=output    timeout=10s
    Element Should Contain    id=output    ${FULL_NAME}
    Element Should Contain    id=output    ${EMAIL}
