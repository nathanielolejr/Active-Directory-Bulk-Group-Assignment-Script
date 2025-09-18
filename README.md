# Active Directory Bulk Group Assignment Script

## Overview
This PowerShell script automates the process of adding multiple users to Active Directory (AD) groups using a CSV file as input. It validates user accounts, assigns them to the specified groups, and generates a summary report.

## Features
- Reads usernames from a CSV file.
- Assigns each user to multiple AD groups.
- Skips invalid or missing users gracefully.
- Generates a summary of successful and failed additions.
- Displays results with color-coded output for quick insights.

## Usage
1. Update the `$csvPath` variable with the path to your CSV file.
   - The CSV must contain a column named **`Username`**.
2. Update the `$groups` array with the AD groups you want users to join.
3. Run the script in a PowerShell session with Active Directory module enabled.

## Example CSV
```csv
Username
jdoe
asmith
bclark
