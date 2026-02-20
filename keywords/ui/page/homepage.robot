*** Settings ***
Library    SeleniumLibrary
Resource    ../../../testdata/environment.robot
Resource    ../../../testdata/test_data.robot

*** Keywords ***
Open browser hotel booking form
    Open Browser    ${WEB_URL}    ${WEB_BROWSER}
    Maximize Browser Window
    Sleep    ${BROWSER_STARTUP_WAIT}

Input and verify firstname
    Input Text    //*[@id='input_comp-lt33fcq41']    ${hotel_booking_firstname}
    ${firstname}=    Get Value    //*[@id='input_comp-lt33fcq41']
    Should Be Equal    ${firstname}    ${hotel_booking_firstname}

Input and verify lastname
    Input Text    //*[@id='input_comp-lt33fcs1']    ${hotel_booking_lattname}
    ${lastname}    Get Value    //*[@id='input_comp-lt33fcs1']
    Should Be Equal    ${lastname}    ${hotel_booking_lattname}

Input and verify phone
    Input Text    //*[@id='input_comp-lt33fcsi1']    ${hotel_booking_mobile_phone}
    ${phone}    Get Value    //*[@id='input_comp-lt33fcsi1']
    Should Be Equal    ${phone}    ${hotel_booking_mobile_phone}

Input and verify email
    Input Text    //*[@id='input_comp-lt33fcsf1']    ${hotel_booking_email}
    ${email}    Get Value    //*[@id='input_comp-lt33fcsf1']
    Should Be Equal    ${email}    ${hotel_booking_email}

Select number of adults
    Click Element    id=collection_comp-lt33fcsl1
    Wait Until Element Is Visible    xpath=//div[@role="listbox"]    timeout=5s
    Click Element    //*[@class="P6sHUt" and contains(text(), '${number_of_adults}')]

Select having pet
    Click Element    //*[normalize-space()='Yes']

Input and verify note
    Input Text    //*[@id='input_comp-lt33fct3']    ${hotel_booking_note}
    ${note}    Get Value    //*[@id='input_comp-lt33fct3']
    Should Be Equal    ${note}    ${hotel_booking_note}

Check accept terms and conditions
    Select Checkbox    //*[@class='cCdhN7']

Click submit
    Click Element    //*[@id='comp-lt33fctj']

Verify message after click submit form
    Wait Until Element Is Visible    //*[@id="comp-ltvkcimc"]
    Element Should Contain    //*[@id='comp-ltvkcimc']    Thanks for submitting!

Verify firstname is empty
    ${firstname}=    Get Value    //*[@id='input_comp-lt33fcq41']
    Should Be Equal    ${firstname}    ${EMPTY}

Verify lastname is empty
    ${lastname}=    Get Value    //*[@id='input_comp-lt33fcs1']
    Should Be Equal    ${lastname}    ${EMPTY}

Verify phone is empty
    ${phone}=    Get Value    //*[@id='input_comp-lt33fcsi1']
    Should Be Equal    ${phone}    ${EMPTY}

Verify email is empty
    ${email}=    Get Value    //*[@id='input_comp-lt33fcsf1']
    Should Be Equal    ${email}    ${EMPTY}

Verify number of adults is empty
    ${number_of_adults}=    Get Value    id=collection_comp-lt33fcsl1
    Should Be Equal    ${number_of_adults}    ${EMPTY}

Uncheck accept terms and conditions
    Unselect Checkbox    //*[@class='cCdhN7']

Verify require field firstname
    ${firstname_invalid}=    Get Element Attribute    //*[@id='input_comp-lt33fcq41']    aria-invalid
    Should Be Equal    ${firstname_invalid}    true

Verify require field lastname
    ${lastname_invalid}=    Get Element Attribute    //*[@id='input_comp-lt33fcs1']    aria-invalid
    Should Be Equal    ${lastname_invalid}    true

Verify require field phone
    ${phone_invalid}=    Get Element Attribute    //*[@id='input_comp-lt33fcsi1']    aria-invalid
    Should Be Equal    ${phone_invalid}    true

Verify require field email
    ${email_invalid}=    Get Element Attribute    //*[@id='input_comp-lt33fcsf1']    aria-invalid
    Should Be Equal    ${email_invalid}    true

Verify require field number of adults
    ${number_of_adults_invalid}=    Get Element Attribute    id=collection_comp-lt33fcsl1    aria-invalid
    Should Be Equal    ${number_of_adults_invalid}    true

Verify require field terms and conditions
    Sleep    1s
    ${terms_and_conditions_invalid}=    Get Element Attribute    //*[@class='cCdhN7']    aria-invalid
    Should Be Equal    ${terms_and_conditions_invalid}    true
