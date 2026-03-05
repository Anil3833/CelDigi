# getDetailsFromWeb.robot Documentation

This Robot Framework test suite automates web browsing to extract contact details and records them in a CSV file.

## File Structure

- **Settings**
  - `Documentation`: Brief description of the suite's purpose.
  - `Resource`: Imports keywords from `../Base/Low_Level_Keyword.robot` and `../Base/WEB_custom_keywords.robot`.
  - `Library`: Uses `re` for regular expressions and `Collections` for list operations.

- **Keywords**
  - `manage_browser` – Opens and navigates to the target website.
  - `clean_company_name` – Removes text after a parenthesis from a company name.
  - `select_2nd_tab_window` – Switches focus to the second browser tab/window.
  - `get_name`, `get_email`, `get_num` – Extract values from specified XPath locations.
  - `Write Header To Csv` – Writes the CSV header using Python's `csv.writer` (UTF-8).
  - `Append Row To Csv` – Appends a data row to the CSV file.

- **Test Cases**
  - `Get Emails` – Main automation scenario:
    1. Launch browser and go to URL.
    2. Set output file and header row.
    3. Loop through each `.portfolio` item:
       - Read and clean company name.
       - Click item and switch to new window.
       - Retrieve name, email, and number.
       - Append the row to CSV.
       - Close detail window and return to main window.

## Notes

- CSV operations use inline Python for correct quoting and UTF-8 encoding.
- XPath indices are hardcoded based on page structure; adjust if the site layout changes.

The suite essentially scrapes and persistently stores contact information by iterating over items on a webpage.