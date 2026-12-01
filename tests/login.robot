*** Settings ***
Resource         ../resources/login.resource
Test Setup       Open Login Page
Test Teardown    Close Browser

*** Test Cases ***
Test-02: Invalid Login
    Login    standard_user    wrong_password
    Get Text    css=[data-test="error"]    contains    Username and password do not match

Test-04: Empty Password
    Login    standard_user    ${EMPTY}
    Get Text    css=[data-test="error"]    contains    Password is required