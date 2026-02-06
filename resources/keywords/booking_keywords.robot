*** Settings ***
Library    Browser
Resource   ../config/config.robot
Resource   ../locators/doctors_list_page.robot
Resource   ../locators/doctor_profile_page.robot
Resource   ../locators/booking_page.robot


*** Keywords ***

Open Doctors Listing Page
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width':1280,'height':900}
    New Page    ${DOCTORS_URL}

    Wait For Elements State    text=All Filters    visible    60s


Apply Available Tomorrow Filter
    Click    ${ALL_FILTERS_BTN}

    Wait Until Keyword Succeeds    20s    2s    Available Tomorrow Should Load

    ${options}=    Get Elements    ${AVAILABLE_TOMORROW}
    Click    ${options}[0]

    Wait Until Keyword Succeeds    30s    2s    Doctor List Should Load


Available Tomorrow Should Load
    ${count}=    Get Element Count    ${AVAILABLE_TOMORROW}
    Should Be True    ${count} > 0


Doctor List Should Load
    ${count}=    Get Element Count    ${FIRST_DOCTOR_NAME}
    Should Be True    ${count} > 0


Open First Doctor Profile
    ${doctors}=    Get Elements    ${FIRST_DOCTOR_NAME}
    Click    ${doctors}[0]

    # Wait for second tab to open
    Wait Until Keyword Succeeds    20s    1s    Tab Should Open

    ${page_ids}=    Get Page Ids
    ${DOCTOR_TAB}=    Set Variable    ${page_ids}[-1]

    # Store doctor tab globally
    Set Suite Variable    ${DOCTOR_TAB}

    # Switch and lock to doctor tab
    Switch Page    ${DOCTOR_TAB}
    Sleep    2s

    Wait For Elements State    ${BOOK_APPOINTMENT_BTN}    visible    40s


Tab Should Open
    ${ids}=    Get Page Ids
    Length Should Be    ${ids}    2


Select Next Available Slot

    # Always switch to doctor tab before any action
    Switch Page    ${DOCTOR_TAB}
    Sleep    1s

    Wait For Elements State    ${BOOK_APPOINTMENT_BTN}    visible    40s
    Click    ${BOOK_APPOINTMENT_BTN}

    Switch Page    ${DOCTOR_TAB}
    Sleep    1s

    Wait For Elements State    ${APPOINTMENT_DRAWER}    visible    40s

    Wait For Elements State    ${TOMORROW_TAB}    visible    40s
    Click    ${TOMORROW_TAB}

    Switch Page    ${DOCTOR_TAB}

    Wait Until Keyword Succeeds    40s    2s    Slot Times Should Load

    ${slots}=    Get Elements    ${TIME_SLOT_BUTTONS}
    Click    ${slots}[0]


Slot Times Should Load
    ${count}=    Get Element Count    ${TIME_SLOT_BUTTONS}
    Should Be True    ${count} > 0


Enter Mobile Number

    # Lock automation to doctor tab
    Switch Page    ${DOCTOR_TAB}
    Sleep    1s

    Wait For Elements State    ${MOBILE_INPUT}    visible    40s
    Fill Text    ${MOBILE_INPUT}    9876543210

    Click    ${CONTINUE_BTN}

    Switch Page    ${DOCTOR_TAB}

    Wait For Elements State    ${OTP_TEXT}    visible    40s
