*** Settings ***
Library    SeleniumLibrary
Resource    ../../testdata/environment.robot
Resource    ../../testdata/test_data.robot
Resource    ../../keywords/ui/page/homepage.robot
Test Teardown    Close All Browsers

*** Test Cases ***
Verify registration form with all input field
    [Tags]    valid
    Open browser hotel booking form
    Input and verify firstname
    Input and verify lastname
    Input and verify phone
    Input and verify email
    Select number of adults
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    # Verify message after click submit form

Verify registration form with single fault firstname
    [Tags]    invalid
    Open browser hotel booking form
    Verify firstname is empty
    Input and verify lastname
    Input and verify phone
    Input and verify email
    Select number of adults
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    Verify require field firstname

Verify registration form with single fault lastname
    [Tags]    invalid
    Open browser hotel booking form
    Input and verify firstname
    Verify lastname is empty
    Input and verify phone
    Input and verify email
    Select number of adults
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    Verify require field lastname

Verify registration form with single fault phone
    [Tags]    invalid
    Open browser hotel booking form
    Input and verify firstname
    Input and verify lastname
    Verify phone is empty
    Input and verify email
    Select number of adults
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    Verify require field phone

Verify registration form with single fault email
    [Tags]    invalid
    Open browser hotel booking form
    Input and verify firstname
    Input and verify lastname
    Input and verify phone
    Verify email is empty
    Select number of adults
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    Verify require field email

Verify registration form with single fault number of adults
    [Tags]    invalid
    Open browser hotel booking form
    Input and verify firstname
    Input and verify lastname
    Input and verify phone
    Input and verify email
    Verify number of adults is empty
    Input and verify note
    Select having pet
    Check accept terms and conditions
    Click submit
    Verify require field number of adults

Verify registration form with single fault terms and conditions
    [Tags]    invalid
    Open browser hotel booking form
    Input and verify firstname
    Input and verify lastname
    Input and verify phone
    Input and verify email
    Select number of adults
    Input and verify note
    Select having pet
    Uncheck accept terms and conditions
    Click submit
    Verify require field terms and conditions
