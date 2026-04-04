# Executive Summary: Cafe Sales Audit

## Overview
The goal of this project was to transform raw transaction data into a high level executive tool that identifies operational inefficiencies and revenue risks. I developed a comprehensive Tableau dashboard to track sales trends, payment method performance, and most critically data integrity issues.

---
## Technical Stack
| Purpose | Libraries |
|----------|------------|
| Data Engineering | `SQL` (MySQL Workbench) |
| Business Intelligence | `Tableau` (Tableau Calculation Language) |

## Dataset Profile
**Source:** [Kaggle – Cafe Sales - Dirty Data for Cleaning Training](https://www.kaggle.com/datasets/ahmedmohamed2003/cafe-sales-dirty-data-for-cleaning-training)

**Author:** Ahmed Mohamed

--- 

**Data Contents**

Volume: 10,000 synthetic transaction records.

Source: Sourced from Kaggle to simulate a "real-world" messy data environment.

Initial State: The dataset was intentionally engineered with high levels of "noise," including missing values, inconsistent naming conventions, and transaction errors.

The Cleaning Challenge: This project served as an end-to-end exercise in data wrangling and validation. To prepare the data for visualisation, I had to:

- Resolve Inconsistencies: Standardised categorical data (e.g., merging variations of item names and payment types).

- Handle Missing Values: Addressed null values in critical fields to ensure accurate sales totals.

- Audit Systemic Errors: Isolated the "ERROR" strings to determine if they were random or patterned. By mapping these errors against time and category, I was able to distinguish between human entry typos and systemic database sync issues.

## Business Performance Highlights

### Sales & Revenue Overview
- 2023 saw significant volatility in net results. A strong start in January which was followed by a sharp decline, reaching an annual low in May before stabilising.

- Fresh categories like juice, salad, and sandwiches are the primary volume drivers, consistently out performing traditional cafe staples like coffee and cake.

- Take out orders maintain a slight edge over in store dining throughout the year, suggesting that operational efficiency and packaging are as critical to revenue as the in store experience.

- Digital wallets have emerged as the leading payment method, followed closely by cash and credit cards, indicating a tech savvy customer base that expects seamless transactions.

### Operational Risk & Integrity Audit
- A critical finding of this audit is that "ERROR" effectively functions as a top five product and a significant payment method.

- There were 126 total system errors logged in payment methods. This is not just a data entry issue; it represents blind revenue where the transaction was completed, but the method was not captured, creating significant reconciliation hurdles.

- 106 item level errors were recorded. These errors peak in February (item errors) and October (payment errors), suggesting potential software instability during specific system updates or high traffic periods.

- In the most sold item audit, the ERROR count is higher than the sales volume for Tea. This indicates that the system is failing to categorise premium items more often than it is selling lower tier ones.

### Executive Recommendations
1.  Doing a point of sales API audit; the October spike in payment method errors suggests a failure in the handoff between the point of sale terminal and the central database. I recommend a technical audit of the API integration to prevent unmapped transactions.

2. staff training & UI review is needed since "ERROR" is appearing in the item sold audit, the interface may be allowing quick keys or generic code to be used when a specific item is out of stock. Standardising these inputs will reclaim lost inventory visibility.

3. The dip in May for revenue should be cross referenced with system downtime logs. If the system was throwing errors during this period, the lost revenue might actually be unrecorded sales rather than a drop in foot traffic.


## Repository Structure
cafe-sales-executive-summary/

├── 01_datasets/

│   ├── cleaned/

│   │   └── cleaned_cafe_sales_dataset.csv

│   └── raw/

│   │   └── raw_cafe_sales_dataset.csv

├── 02_sql_cleaning/

│   └── cafe_sales_cleaned.sql

├── 03_reports/

│   ├── cafe_sales_dashboard.twbx

│   └── tableau_calculations.md

├── 04_dashboard_visuals/

│   ├── slide_1_executive_sales_overview.png

│   └── slide_2_errors_audit.png

├── .env

├── .env.example

├── .gitignore

└── README.md