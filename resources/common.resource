*** Settings ***
Library    Browser

*** Variables ***
${BASE_URL}    https://www.saucedemo.com/
${USERNAME}    standard_user
${PASSWORD}    secret_sauce

*** Keywords ***
Launch Application
    New Browser    chromium    headless=True
    New Context
    New Page    ${BASE_URL}

Login As Customer
    Fill Text    id=user-name    ${USERNAME}
    Fill Text    id=password    ${PASSWORD}
    Click    id=login-button

Verify Successful Login
    Get Url    contains    inventory.html

Add Backpack To Cart
    Click    id=add-to-cart-sauce-labs-backpack

Open Shopping Cart
    Click    css=.shopping_cart_link

Verify Backpack In Cart
    Get Text    css=.inventory_item_name
    ...    ==    Sauce Labs Backpack

Complete Checkout
    Click    id=checkout
    Fill Text    id=first-name    Test
    Fill Text    id=last-name    Customer
    Fill Text    id=postal-code    65100
    Click    id=continue
    Click    id=finish

Verify Order Confirmation
    Get Text    css=.complete-header
    ...    ==    Thank you for your order!

Close Application
    Close Browser    ALL