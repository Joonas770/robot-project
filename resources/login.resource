*** Settings ***
Library    Browser

*** Variables ***
${URL}    https://www.saucedemo.com/

*** Keywords ***
Open Login Page
    New Browser    chromium    headless=False
    New Context
    New Page    ${URL}

Login
    [Arguments]    ${username}    ${password}
    Fill Text    id=user-name    ${username}
    Fill Text    id=password    ${password}
    Click    id=login-button