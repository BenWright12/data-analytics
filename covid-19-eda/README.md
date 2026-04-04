# Global COVID-19 Pandemic: Resilience & Diagnostic Efficacy Analysis

## Overview
This project presents a comprehensive Exploratory Data Analysis of the initial global response to the COVID-19 pandemic (January – July 2020). By integrating infection statistics, mortality rates, and national testing logs, the analysis identifies how testing intensity (the depth of diagnostic surveillance) served as the primary driver for national resilience to lower mortality outcomes across disparate WHO regions.

---

## Objectives
- Quantify testing intensity (tests conducted per confirmed case) as the definitive metric for pandemic national resilience.
- Map the correlation between diagnostic scale and mortality rates to identify the diagnostic advantage held by leading nations.
- Identify the resilience gap where health infrastructure failed to scale alongside viral transmission.
- Segment global performance into resilience tiers (Leader, Stable, Vulnerable) based on the balance of testing, recovery, and death rates.
- Correlate regional healthcare infrastructure with the velocity of recovery trajectories.
- Provide data backed recommendations for diagnostic benchmarks to inform future global health policy.

## Technical Stack
| Purpose | Libraries |
|----------|------------|
| Data Engineering | `SQL` (MySQL Workbench) |
| Data Handling | `Pandas`, `Numpy` |
| Data Visualisation | `Matplotlib`, `Seaborn`, |
| Business Intelligence | `Power BI` (DAX) |
| Environment | `Jupyter Notebook` |

## Dataset Profile
**Source:** [Kaggle – COVID-19 Dataset](https://www.kaggle.com/datasets/imdevskp/corona-virus-report)

**Author:** Devakumar K. P. 

--- 
The analysis utilises a high integrity database reconstructed through SQL based Data Engineering, covering the critical 2020 pandemic onset. The raw data was processed in a relational environment to ensure referential integrity between infection counts and diagnostic infrastructure.
- Standardised time series data covering daily confirmed cases, deaths, and recoveries across 180+ countries.
- National testing volumes used to calculate diagnostic depth and testing intensity.
- Categorisation of nations into regional blocks (Americas, Europe, Western Pacific, etc.) to evaluate policy effectiveness by continent.
- Contextual data used to scale metrics (e.g., Tests per 1M People) to allow for fair cross border comparisons.

## Analytical Workflow
### Data Engineering and Integration
The core of the project relies on a robust SQL processing layer to transform raw reporting logs into a unified analytical view:
- Using ALTER TABLE and RENAME commands to normalise column headers (e.g., New cases to New Cases) for a consistent title case schema.
- Performing UPDATE queries to standardise country identifiers (e.g., 'Taiwan*' to 'Taiwan') and conducted null value audits using CASE and SUM logic.
- Creating the v_global_resilience_trends view using LEFT JOIN and advanced logic:
    - Applying CAST(AS FLOAT) to ensure high precision division for intensity metrics.
    - Implementing NULLIF to prevent Division by Zero errors.
    - Using COALESCE to handle data sparsity in regions like China and Algeria, replacing potential NULLs with 0 to ensure downstream visual stability.

### Exploratory Data Analysis
- Ingesting the SQL views into Pandas to identify the inflection point where transmission velocity began to outpace testing capacity.
- Developing logic to segment nations into tiers based on their ability to maintain testing intensity above the 50:1 threshold.
- Employing Seaborn and Matplotlib to visualise the relationship between diagnostic depth and case fatality rates.

## Key Findings
- The EDA reveals a strong negative correlation between testing volume and mortality. Nations that maintained a testing intensity of >50:1 (tests per positive case) consistently experienced lower mortality rates than those that fell below 10:1.
- A critical finding was the global stagnation in testing growth during the peak of the first wave. The data suggests that many national laboratories hit a scaling wall exactly when transmission velocity was at its highest.
- The Western Pacific region emerged as the resilience leader. The analysis showed that regions with prior pandemic preparedness were able to maintain higher testing to case ratios even as raw numbers spiked.
- Significant disparities were identified in vulnerable tier nations, where high population density and low diagnostic infrastructure created a dangerous gap in viral visibility.

## Strategic Recommendations
- Public health policies should mandate a maintenance testing intensity of 50:1. The EDA proves that once this ratio drops, leading to uncontained community spread.
- Global health investment should be prioritised toward scaling laboratory throughput in vulnerable tier regions to bridge the 24.52 point resilience gap identified in the data.
- Since diagnostic effectiveness diminishes as case numbers rise, national response plans must trigger maximum testing capacity at the first sign of local transmission, rather than reacting to hospitalisations.

## Repository Structure
covid-19-eda/

├── 01_datasets/

│   ├── cleaned/

│   │   ├── cleaned_country_wise_latest.csv

│   │   ├── cleaned_full_grouped.csv

│   │   ├── cleaned_usa_county_wise.csv

│   │   ├── cleaned_v_global_resilience_trends.csv

│   │   └── cleaned_worldometer_data.csv

│   └── raw/

│   │   ├── raw_country_wise_latest.csv

│   │   ├── raw_day_wise.csv

│   │   ├── raw_full_grouped.csv

│   │   ├── raw_usa_county_wise.csv

│   │   └── raw_worldometer_data.csv

├── 02_sql_cleaning/

│   └── covid_19_data_cleaned.sql

├── 03_notebooks/

│   └── covid_19_eda.ipynb

├── 04_eda_visualisations/

│   ├── plot_1_top_10_most_resilient_testers_as_of_2020_07_27.png

│   ├── plot_2_correlation_between_testing_intensity_and_morality_rate.png

│   ├── plot_3_testing_intensity_vs_recover_rate.png

│   ├── plot_4_top_10_countries_by_recovery_rate_and_their_testing_intensity.png

│   ├── plot_5_testing_intensity_by_who_region.png

│   └── plot_6_evolution_of_testing_intensity_top_10_most_affected_countries.png

├── 05_reports/

│   ├── visuals/

│   │   ├── covid_19_dashboard_visualisation.pdf

│   │   ├── slide_1_covid_19_global_resilience_overview.png

│   │   ├── slide_2_covid_19_efficiency_and_correlation.png

│   │   └── slide_3_covid_19_risks_and_strategic_outlook.png

│   ├── covid_19_dashboard.pbix

│   ├── measures.dax

│   └── README.md

├── .env

├── .env.example

├── .gitignore

├── README.md

└── requirements.txt