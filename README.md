# 🧪 2110583 – Practical Software Testing and Quality Assurance  
## 📘 Section 119 – Individual Assignment  

### 🧑🏻‍💻 Submitted by: Worachart Poungtubtim 6733226921

This repository contains the individual assignment for **2110583 Section 119 – Practical Software Testing and Quality Assurance**.

The assignment is implemented using _Robot Framework_.

---

## 📋 Assignment Description

This assignment requires implementing automated test scripts using Robot Framework based on the workshop conducted during class.

The implemented scenarios include:

- Happy Case scenario (valid form submission)
- Single False validation tests (required fields only)

**Source Website:**  
[Hotel Booking Form](https://panaryco.wixsite.com/myhotel?utm_source=chatgpt.com)

---

## ✅ Required Fields Under Test

The following required fields are validated:

- firstname  
- lastname  
- phone  
- email  
- number of adults  
- terms and conditions  

For Single False testing:
- Each required field is tested individually with invalid or missing input.
- All other fields remain valid.
- The system must correctly display validation errors.

---

## 🛠 Tech Stack

- [Robot Framework](https://robotframework.org/)
- [SeleniumLibrary](https://robotframework.org/SeleniumLibrary/)
- [Selenium WebDriver](https://www.selenium.dev/documentation/)  

---

## ⚙️ Environment Configuration

The environment configuration file is located at:

`testdata/environment.robot`

This file defines configurable variables used by the test suite.

Due to page loading timing differences across environments, a configurable variable is introduced:

`${BROWSER_STARTUP_WAIT}`

This variable is used to handle initial page loading delays and reduce test flakiness.

You may adjust this value based on your internet speed and system performance.

Example:

`${BROWSER_STARTUP_WAIT}    3s`

---

## ▶️ How to Run the Tests

1. Install dependencies:

```
pip install robotframework
pip install robotframework-seleniumlibrary
```

2. Run the test file:

```
robot .\testcases\master\verify_hotel_booking_form.robot
```

3. Run a specific test case:

```
robot -t "Test Case Name" .\testcases\master\verify_hotel_booking_form.robot
```

---

## 📝 Notes

- The automation follows the techniques demonstrated in class.
- Validation tests are implemented only for required fields.
- Timing configuration was improved using an environment-based wait variable to reduce flakiness.

---

Course: 2110583 Practical Software Testing and Quality Assurance  
Section: 119