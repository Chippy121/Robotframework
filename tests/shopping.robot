*** Settings ***
Resource    ../resources/common.resource
Test Setup    Launch Application
Test Teardown    Close Application

*** Test Cases ***
TC01 Valid Customer Login
    [Tags]    smoke    regression
    Login As Customer
    Verify Successful Login

TC02 Add Product To Shopping Cart
    [Tags]    smoke    regression
    Login As Customer
    Add Backpack To Cart
    Open Shopping Cart
    Verify Backpack In Cart

TC03 Complete Customer Checkout
    [Tags]    regression    e2e
    Login As Customer
    Add Backpack To Cart
    Open Shopping Cart
    Complete Checkout
    Verify Order Confirmation