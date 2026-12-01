*** Settings ***
Documentation     Shopping cart functionality testing
Resource         ../resources/common_keywords.robot
Variables        ../variables/products.json


*** Test Cases ***
Test-11: Removing items from the shopping cart
    Open the Swag Labs website
    Log In
    Add Items
    Open Cart
    Remove Item
    Verification

*** Keywords ***
Add Items

    Click Element    id:add-to-cart-sauce-labs-backpack
    Wait Until Element Is Visible    id:remove-sauce-labs-backpack

    Click Element    id:add-to-cart-sauce-labs-bike-light
    Wait Until Element Is Visible    id:remove-sauce-labs-bike-light

    Element Text Should Be    class:shopping_cart_badge    2

Open Cart
    Click Element    class:shopping_cart_link
    Wait Until Location Contains    cart.html
    Page Should Contain    ${backpack}[name]
    Page Should Contain    ${bikelight}[name]


Remove Item
    Click Element    id:remove-sauce-labs-backpack

Verification
    Page Should Not Contain    ${backpack}[name]
    Page Should Contain        ${bikelight}[name]