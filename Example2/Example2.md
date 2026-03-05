# Example2 Folder Documentation

This directory contains Robot Framework scripts, supporting resources, and a Python helper for interacting with a dashboard, generating statistics, capturing screenshots, and sending results to Telegram.

## 📁 Files Breakdown

- **example2.Html**
  - Basic HTML template that fetches JSON data from `SomeSource-S3Bucket.json` and populates a table.
  - Styled for compact table presentation and logs fetched data to console.

- **example2_steps.robot**
  - Defines high-level workflow keywords used by test cases:
    - Date utilities (`Get Today Date`).
    - Screenshot capture (`Capture some Screenshot`).
    - Telegram send wrappers (`Send Screenshots to Telegram`, `send_SS_as_Person1`).
    - Page zoom helper.
    - Database connection and querying utilities for "Some Statistics".
    - Table processing and JSON file creation (leverages `RPA.Tables`).
    - Uploading files to S3 and sending statistics to Telegram.

- **manage_example2_setup.robot**
  - Setup keywords for the Example2 environment, including browser management, login flows, and configuration values.
  - Imports multiple libraries (`DatabaseLibrary`, `RPA.Tables`, etc.) and shared resources.
  - Contains variables for session strings, PowerShell script location, and S3 bucket path.

- **prod_example2_ts.robot**
  - The primary test suite orchestrating full execution in production scenarios (not yet read but assumed to call the steps and setup keywords).

- **sendTGStep.py**\n  - Python helper class `kellyStep` for sending Telegram messages via Telethon.
  - Supports dynamic session strings and sending text or files to a group.

## 🛠️ Workflow Summary

1. **Browser & Environment Setup**
   - Handled via `manage_example2_setup.robot` keywords like `manage_example2_browser` and login routines.

2. **Data Retrieval & Processing**
   - Database connections to pull user lists and run queries for "Some Statistics." Data is converted into tables, cleaned, sorted, and optionally exported as JSON.

3. **Reporting & Notifications**
   - Screenshots of HTML tables or dashboard elements taken and optionally uploaded to S3.
   - Telegram messaging logic is encapsulated in `Send Screenshots to Telegram` and `send_review`. The Python `sendTGStep.py` sends messages using the Telethon library.

4. **Support Utilities**
   - Date formatting, zoom control, file upload commands, JSON creation, and data transformations are provided as reusable keywords.

---

> This README gives an overview of the Example2 folder; adjust or extend the documentation when introducing new keywords or restructuring files.
