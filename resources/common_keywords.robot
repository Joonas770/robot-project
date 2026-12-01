*** Settings ***
Documentation    Common keywords file for robot         
Library          RPA.Browser.Selenium
Resource         ../variables/config.robot


*** Keywords ***

Open the Swag Labs website
    Open Available Browser     ${URL}    options=add_argument("--incognito")

Log In
    Input Text         id:user-name     ${USERNAME}
    Input Password     id:password      ${PASSWORD}
    Click Element      id:login-button