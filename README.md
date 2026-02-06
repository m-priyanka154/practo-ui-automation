# Practo UI Automation – Doctor Appointment Booking

This project automates a simple doctor appointment booking flow on Practo using Robot Framework and Playwright Browser library.

The objective is to mimic a real user journey from searching a doctor to reaching the OTP verification step.

---

## Automation scenario covered

The automation performs the following steps:

1. Launches Practo doctors listing page
2. Applies "Available Tomorrow" filter
3. Selects the first doctor from the search results
4. Clicks on "Book Appointment"
5. Chooses tomorrow’s availability
6. Selects one of the available time slots
7. Enters mobile number
8. Proceeds to OTP verification screen

OTP validation is not automated.

---

## Tools and technologies

- Robot Framework
- Playwright Browser Library
- Python
- Chromium browser

---

## Project layout

ui-automation-practo/

tests/
- booking_flow.robot

resources/
- keywords/
    - booking_keywords.robot
- locators/
    - doctors_list_page.robot
    - doctor_profile_page.robot
    - booking_page.robot
- config/
    - config.robot

requirements.txt  
README.md

---

## Steps to execute the automation

### 1. Clone the repository

git clone <repo-url>  
cd ui-automation-practo

---

### 2. Setup virtual environment

python -m venv venv

Activate environment:

Windows:
venv\Scripts\activate

Mac/Linux:
source venv/bin/activate

---

### 3. Install required packages

pip install -r requirements.txt

---

### 4. Install Playwright browsers

rfbrowser init

---

### 5. Execute the test

robot tests/booking_flow.robot

---

## Test execution output

After running the test, Robot Framework generates:

- log.html – step-by-step execution details
- report.html – overall test summary
- output.xml – execution data file

These files help in debugging and reporting.

---

## Key observation

When a doctor is selected:

- The doctor profile opens in a separate tab
- However, the appointment booking flow continues in the original tab

Automation is designed based on this actual application behavior.

---

## Scope limitations

The automation stops at OTP screen and does not include:

- OTP verification
- Payment process
- Patient information submission

---

## Objective of the assignment

This project demonstrates:

- Understanding of UI automation flow
- Proper locator strategy
- Handling dynamic UI elements
- Synchronization and waits
- Robot Framework project organization

---

