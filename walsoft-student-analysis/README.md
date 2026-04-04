# Executive Summary: Walsoft Global Student Enrolment and Performance Analysis 

## Overview
The goal of this project was to synthesise diverse student enrollment data, technical proficiency scores, and engagement metrics into a strategic dashboard. I developed a three view Power BI dashboard to evaluate the demographic profile of the cohort, identify correlations between technical skill sets, and determine the primary drivers of student success in entry examinations.

---
## Technical Stack
| Purpose | Libraries |
|----------|------------|
| Data Engineering | `SQL` (MySQL Workbench) |
| Business Intelligence | `Power BI` (DAX) |

## Dataset Profile
**Source:** [Kaggle – BI intro to data cleaning eda and machine learning](https://www.kaggle.com/datasets/walekhwatlphilip/intro-to-data-cleaning-eda-and-machine-learning)

**Author:** Walekhwa Tambiti Leo Philip

--- 

**Data Contents**

Volume: 77 unique student records across multiple global regions.

Source: Sourced from Kaggle to simulate a "real-world" messy data environment.

Attributes: Geographic residence, gender, age, previous education levels, technical skill ratings (Python/Database), and engagement metrics (Study Hours).

Initial State: The dataset was intentionally engineered with high levels of "noise," including missing values, inconsistent naming conventions, blank spaces, different data types and more.

The Cleaning Challenge: To ensure a "single source of truth", the raw data required preprocessing to handle categorical inconsistencies:

- Column names were renamed to to make the data more readable and easy to use in the visualisation process.

- I resolved naming variations in the residence data (e.g., "BI Residence," "BI_Residence," and "BI-Residence") to ensure accurate mapping and country level aggregation.

- Diverse educational backgrounds have been categorised ranging from "Night School" to "Doctorate", to allow for meaningful comparative analysis of technical proficiency.

- I Standardised technical skill scores and exam results to a 0–100 scale to facilitate linear regression and influencer analysis.

## Business Performance Highlights

### Enrollment & Student Profile
- The cohort is mature, with an average age of 35.21. The gender distribution is relatively balanced, though females represent a slight majority at 55.84% (43 students).

- Bachelors degrees are the most common previous education level, serving as the primary pipeline for the program.

- While the student body is global (spanning Europe and Africa), there is a significant concentration in Norway, which leads across almost all performance metrics.

### Technical Proficiency & Skill Correlation
- A linear regression analysis confirms a strong positive correlation between Python and Database skills. Students who excel in one technical area are statistically likely to perform highly in the other.

- Students with a Bachelors or Masters background demonstrate the highest total technical skill volumes. Interestingly, "Night School" graduates show competitive proficiency, often outperforming "Diploma" and "Doctorate" holders in total Python skill accumulation.

- Norway is the clear outlier in technical talent, possessing a skill volume significantly higher than the next closest regions (Uganda and Germany).

### Engagement & Performance Drivers
- Key Influencer analysis reveals that Study Hours are the number one predictor of exam success. On average, when study hours increase by 12.66 units, entry exam scores increase by 6.7 points.

- Technical proficiency in Python and Databases also acts as a significant influencer, an increase in Python skills by 15 points typically yields a 5.45 point lift in exam performance.

- The treemap analysis shows that the highest concentration of engagement (Study Hours) is found within the Bachelors (Male and Female) and Night School (Female) segments, suggesting these groups are the most committed to the curriculum.

### Executive Recommendations
1. Targeted Support for "High School" & "Doctorate" Segments are required. These groups show the lowest technical proficiency and engagement. Tailored bridge courses or introductory modules could help close the gap with the Bachelors level majority.

2. Incentivise High Volume Studying as it could increase overall grades. Since study hours have a direct, measurable impact on exam scores, implementing gamified "study streaks" or structured laboratory hours could move the needle on overall cohort passing rates.

3. Given the success of the Norwegian cohort, the program should analyse the specific recruitment or preparatory conditions in that region to replicate that success in emerging markets like Uganda and Germany.

## Repository Structure
walsoft-student-analysis/

├── 01_datasets/

│   ├── cleaned/

│   │   └── cleaned_walsoft_dataset.csv

│   └── raw/

│   │   └── raw_walsoft_dataset.csv

├── 02_sql_cleaning/

│   └── walsoft_student_analysis_cleaned.sql

├── 03_reports/

│   ├── measures.dax


│   └── walsoft_student_analysis_dashboard.pbix 

├── 04_dashboard_visuals/

│   ├── slide_1_enrolment_insights_and_student_profile.png

│   ├── slide_2_technical_proficiency.png

│   ├── slide_3_engagement_analytics.png

│   └── walsoft_student_analysis_dashboard_visualisation.pdf

├── .env

├── .env.example

├── .gitignore

└── README.md