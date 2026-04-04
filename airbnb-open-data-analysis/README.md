# Executive Summary: NYC Airbnb Open Data Analysis

## Overview
The goal of this project was to synthesise granular listing data into a strategic executive dashboard that evaluates market health, pricing consistency, and host quality. I developed a multi-view Tableau dashboard to visualise investment potential, audit host reliability, and analyse supply chain dynamics across New York City’s five boroughs.

---
## Technical Stack
| Purpose | Libraries |
|----------|------------|
| Data Engineering | `SQL` (MySQL Workbench) |
| Business Intelligence | `Tableau` (Tableau Calculation Language) |

## Dataset Profile
**Source:** [Kaggle – Airbnb Open Data](https://www.kaggle.com/datasets/arianazmoudeh/airbnbopendata/data)

**Author:** Arian Azmoudeh

--- 

**Data Contents**

Volume: Comprehensive listing records covering 2003–2022.

Source: Sourced from Kaggle to simulate a "real-world" messy data environment.

Initial State: The dataset was intentionally engineered with high levels of "noise," including missing values, inconsistent naming conventions, blank spaces, different data types and more.

The Cleaning Challenge: To ensure the dashboard reflected accurate market conditions, the raw data required significant preprocessing:

- Outlier Management: I have filtered extreme values in "Minimum Nights" (e.g. 999+ days) to normalise the box plot distributions for accurate borough comparison.

- Logic Validation: Verified the linear relationship between listing price and service fees to confirm platform algorithm consistency.

- Geolocation Audit: Mapped lat/long coordinates to distinct boroughs to create the spatial density and price category maps.

## Business Performance Highlights

### Investment and Pricing Strategy
-  A linear regression analysis confirms a strict, deterministic relationship between Price and Service Fee across all room types. The platform consistently applies a fixed percentage fee regardless of the listing category (Entire Home vs. Shared Room).

- Surprisingly, the average price points for "Entire home/apt," "Private room," and "Shared room" hover within a similar high value range, suggesting that the location of the property may be a stronger price driver than room type alone.

- The "Neighbourhood Price Category Audit" reveals that "Upscale" and "Luxury" listings are heavily concentrated in Manhattan, while "Budget" options are pushed to the peripheral boroughs.

### Host Trust and Reliability
- Private rooms and entire homes dominate the market share, with shared rooms representing a negligible fraction of inventory. This trend has remained consistent from 2003 to 2022.

- Manhattan and Brooklyn show extreme variance in minimum stay requirements (large whiskers in the box plot), ranging from 1 night to 30+ nights. This variance likely reflects the tension between short term tourists and hosts attempting to comply with (or bypass) local housing regulations.

- High availability listings are clustered in central Manhattan and Northern Brooklyn, validating these areas as the primary zones for professional, full time hosting operations.

### Executive Recommendations
1.  With a market wide average rating of only 3.3 and less than 50% verified hosts, there is an urgent need for a quality control programme. Incentivising verification and removing consistently low rated listings (1-2 stars) could boost consumer trust.

2. The fluctuations in minimum stay requirements in Manhattan creates a confusing user experience. Implementing standardised buckets (e.g., short stay vs. monthly rental) in the search UI would help users navigate these regulatory complexities.


## Repository Structure
airbnb-open-data-analysis/

├── 01_datasets/

│   ├── cleaned/

│   │   └── cleaned_airbnb_open_dataset.csv

│   └── raw/

│   │   └── raw_airbnb_open_dataset.csv

├── 02_sql_cleaning/

│   └── airbnb_open_data_cleaned.sql

├── 03_reports/

│   ├── airbnb_open_data_dashboard.twbx

│   └── tableau_calculations.md

├── 04_dashboard_visuals/

│   ├── slide_1_investment_and_pricing.png

│   ├── slide_2_host_trust_and_reliability.png

│   └── slide_3_supply_and_inventory.png

├── .env

├── .env.example

├── .gitignore

└── README.md