*** Settings ***
Library     Browser
Resource    ../resources/keywords/booking_keywords.robot

*** Test Cases ***
Doctor Appointment Booking Flow
    [Documentation]    Mandatory Automation Flow on Practo [cite: 18]
    Open Doctors Listing Page
    Apply Available Tomorrow Filter
    Open First Doctor Profile
    Select Next Available Slot
    Enter Mobile Number