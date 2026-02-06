*** Variables ***

${BOOK_APPOINTMENT_BTN}      xpath=(//button[@data-qa-id="book_button"])[1]

# drawer panel after clicking appointment
${APPOINTMENT_DRAWER}        css=div.c-slots-header

# Tomorrow tab
${TOMORROW_TAB}    xpath=(//div[@data-qa-id="date_selector"])[2]

# slot times
${TIME_SLOT_BUTTONS}         css=div[data-qa-id="slot_time"]
