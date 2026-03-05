# Example3 Overview

This directory contains Robot Framework test suites and keywords for the "Some" application, covering both UI and API scenarios along with global utilities.

## Structure

- `manage_exampleQA_setup.robot` – Custom keyword library for browser management, login
actions, and API token retrieval. Pulls in many resources from the shared
`Base` and `Some` directories.

- `some_api_steps.robot` – API test keywords that exercise the Some application
endpoints (login validation, user search, error cases). Uses shared resources
and test data.

- `some_global_steps.robot` – Generic keywords used across UI tests, such as
language translation actions.

- `prod_exampleQA_ui_ts.robot` – UI test suite targeting production login and
registration flows. Includes a suite setup/teardown and several test cases with
tags for tracking.

## Key Details

### manage_exampleQA_setup.robot
- Sets up browser initialization and teardown keywords.
- Implements login/logout flows for staging environment.
- Provides API helper to fetch access tokens for authorization testing.

### some_api_steps.robot
- Validates login responses for wrong email/password cases.
- Queries user lists and individual user details.
- Compares responses against predefined JSON test data.

### some_global_steps.robot
- Includes translation helpers to switch the application UI between
  English and Simplified Chinese.
- Relies on element locators defined in `Some_global_elements.robot` and the
  setup keywords from `manage_Some_setup.robot`.

### prod_exampleQA_ui_ts.robot
- Contains UI scenarios such as login, password visibility, translation, and
  registration error validations.
- Uses tags (e.g., `C2717`, `C2720`) likely corresponding to test case IDs.
- Employs `Suite Setup`/`Suite Teardown` for browser lifecycle.

## Usage Notes

To execute the UI tests run the suite with the Robot Framework runner
in the `CelDigi	terminal` after navigating to the directory:

```powershell
robot prod_exampleQA_ui_ts.robot
```

API keywords can be imported into other suites or executed via a
higher-level test suite.

---

Refer to other documentation folders or markdown files in parent
directories for additional guidelines on running tests and sensitive data handling.