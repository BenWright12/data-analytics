# RavenStack: SaaS Growth and Revenue Operations Analysis

## Overview
This project presents a comprehensive Exploratory Data Analysis (EDA) of RavenStack, a scaling SaaS organisation. By integrating accounts data, subscription data, feature usage data, support ticket logs, and churn event records, the analysis identifies the primary drivers behind a 750% annual revenue surge while uncovering operational bottlenecks that threaten long-term customer retention.

---

## Objectives
- Uncover the total revenue Ravenstack has made since launching in 2023.
- Reconstruct 2024 starting MRR and map the monthly growth trajectory.
- Identify seasonal trends and the retention gap occurring in late Q4.
- Establish the top 5% customers by identifying their industry and geographical location.
- Correlate support ticket resolution velocity with customer sentiment and refund requests.
- Provide data backed recommendations to optimise the enterprise tier service model.

## Technical Stack
| Purpose | Libraries |
|----------|------------|
| Data Engineering | `SQL` (MySQL Workbench) |
| Data Handling | `Pandas`, `Numpy` |
| Static Visualisation | `Matplotlib`, `Seaborn`, `Squarify` |
| Interactive Visualisation | `Plotly Express`, `Plotly Graphic Objects` |
| Natural Language Processing | `Textblob` |
| Formatting & Styling | `Matplotlib.ticker`, `Matplotlib.lines` |
| Business Intelligence | `Power BI` (DAX) |
| Environment | `Jupyter Notebook` |

## Dataset Profile
**Source:** [Kaggle – SaaS Subscription & Churn Analytics Dataset](https://www.kaggle.com/datasets/rivalytics/saas-subscription-and-churn-analytics-dataset)

**Author:** River @ Rivalytics 

--- 
The analysis utilises cleaned CRM and billing datasets covering the 2023–2024 fiscal periods:
- Accounts - Account information regarding industry, geographical location and tier plans.
- Subscriptions - Monthly Recurring Revenue (MRR) categorised by Plan Tier (Basic, Pro, Enterprise).
- Feature Usage - Dates of when specific features were used, usage count and how long they were used for.
- Churn Records - Cancellation dates, refund amounts and reason codes (e.g., pricing, competitor, technical issues).
- Support Logs - Timestamps for ticket creation and resolution used to calculate service level agreement (SLA) performance.

## Analytical Workflow
### Data Engineering and Integration
- Standardised unique identifiers across disparate databases to ensure 100% merge accuracy.
- Transformed incomplete monthly string data into standardised datetime objects to facilitate accurate time series modeling.
- Constructed a master revenue waterfall data frame to track net movement.

### Financial Logic Modeling
- Calculated the 2023 year end opening balance by aggregating historical sales adjusted for historical churn.
- Developed an iterative logic to step through new sales and churn loss to reconcile with year end MRR.

### Operational Performance Correlation
- Calculated mean resolution time (MRT) across four priority levels.
- Applied NLP sentiment analysis to customer feedback to identify specific churn triggers.

## Key Findings
- Annual revenue expanded from $1.98M to $16.46M, representing a 750.63% growth rate.
- Support resolution averages 35 hours across all priorities. The data indicates a lack of SLA differentiation between low and urgent tickets, a key friction point for enterprise accounts.
- Significant churn volatility was identified in December (-$18.5k), primarily driven by price to value sentiment during renewal cycles.

## Strategic Recommendations
- Differentiate resolution targets by priority level. Reducing urgent ticket MRT from 34 hours to <4 hours is estimated to reclaim 15% of at risk revenue.
- Deploy automated alerts for accounts showing declining feature usage paired with high support frequency.
- Focus retention efforts on the enterprise tier, which accounts for the vast majority of RavenStack’s revenue share.

## Repository Structure
ravenstack-saas-eda/

├── 01_datasets/

│   ├── cleaned/

│   │   ├── cleaned_ravenstack_accounts.csv

│   │   ├── cleaned_ravenstack_churn_events.csv

│   │   ├── cleaned_ravenstack_feature_usage.csv

│   │   ├── cleaned_ravenstack_subscriptions.csv

│   │   └── cleaned_ravenstack_support_tickets.csv

│   └── raw/

│   │   ├── raw_ravenstack_accounts.csv

│   │   ├── raw_ravenstack_churn_events.csv

│   │   ├── raw_ravenstack_feature_usage.csv

│   │   ├── raw_ravenstack_subscriptions.csv

│   │   └── raw_ravenstack_support_tickets.csv

├── 02_sql_cleaning/

│   └── ravenstack_datasets_cleaned.sql

├── 03_notebooks/

│   ├── 01_further_data_cleaning.ipynb

│   └── 02_ravenstack_eda.ipynb

├── 04_eda_visualisations/

│   ├── plot_1_total_monthly_recurring_revenue_mrr.png

│   ├── plot_2_segmented_revenue_trajectory_monthly_flow_by_plan_tier.png

│   ├── plot_3_global_user_distribution.png

│   ├── plot_4_revenue_composition_and_tier_distribution_analysis.png 

│   ├── plot_5_revenue_vs_product_alignment.png

│   ├── plot_6_churn_audit_refund_impact_by_reason_and_month.png

│   ├── plot_7_churn_friction_map_support_volume_vs_sentiment.png

│   ├── plot_8_resolution_vs_response_times.png

│   ├── plot_9_customer_satisfaction_score_breakdown.png

│   ├── plot_10_fy2024_annual_revenue_audit_growth_vs_refund_attrition.png 

│   └── plot_11_fy2024_monthly_revenue_audit_sales_vs_refund_attrition.png

├── 05_reports/

│   ├── visuals/

│   │   ├── ravenstack_dashboard_visualisation.pdf

│   │   ├── slide_1_ravenstack_sales_and_customer_engagement.png

│   │   ├── slide_2_ravenstack_churn_volume_and_company_lapses.png

│   │   ├── slide_3_ravenstack_product_and_activity_analysis.png

│   │   └── slide_4_ravenstack_sla_compliance_report.png

│   ├── measures.dax

│   ├── ravenstack_dashboard.pbix

│   └── README.md

├── .env

├── .env.example

├── .gitignore

├── README.md

└── requirements.txt