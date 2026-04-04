# Executive Summary: Ravenstack FY2024 Performance Audit

This folder contains the final Business Intelligence assets for the Ravenstack performance audit. The dashboard translates complex data cleaning and exploratory analysis into a strategic tool for monitoring SaaS growth and operational friction.

## Business Performance Highlights

### Exponential Revenue Velocity
The data reveals a massive growth trajectory, with the 2024 Net Result reaching a peak in December.

- The platform achieved a total Net Result of $10.02M, representing a 750% increase from the 2023 baseline.

- While the Pro Tier remains the most popular (35.6% of users), the revenue trend shows significant scaling across all segments in Q4.

### Operational Bottlenecks
A critical finding from the support audit shows that resolution times are not currently aligned with ticket priority.

- The Average Resolution Time is 35.86 hours, regardless of whether a ticket is marked as 'Low' or 'Urgent'.

- Only 38.95% of users report being "Satisfied" (Score 4-5), while a large portion (41.25%) have "No Score", indicating a significant gap in feedback collection and service speed

### Churn & Friction Analysis
Churn refunds saw a dramatic spike in late 2024, rising from a 2023 total of $767.53 to over $7.88K in 2024.

- "Missing Features" and "Pricing" (Too Expensive) were identified as the leading causes for account cancellations.

- Feature_24 is the most utilised tool by time but also contributes to high error counts, suggesting that stability issues in core features may be driving "Product Friction" churn.

## Strategic Recommendations
- Implement a priority based routing system to pull "Urgent" resolution times below the current 35 hour average.

- Prioritise debugging for Feature_24 to reduce user friction in the most used area of the platform.

- Targeted outreach for "Pro" tier users reaching their 12 month mark to mitigate the end-of-year churn spikes seen in the data.

## File Directory
* [Ravenstack Dashboard](./ravenStack_dashboard.pbix): The full interactive Power BI report.
* [Executive Summary](./visuals/ravenstack_dashboard_visualisation.pdf): A portable, print ready version of the dashboard views.
* If the PDF is inaccessible due to compatibility issues, there are .png files within the visuals folder to view. Please see the links below to each dashboard slide:
    - [Sales and Customer Engagement slide](./visuals/slide_1_ravenstack_sales_and_customer_engagement.png)
    - [Churn Volume and Company Lapses slide](./visuals/slide_2_ravenstack_churn_volume_and_company_lapses.png)
    - [Product and Activity Analysis slide](./visuals/slide_3_ravenstack_product_and_activity_analysis.png)
    - [SLA Compliance Report slide](./visuals/slide_4_ravenstack_sla_compliance_report.png)
* [Measures](./measures.dax): Documented DAX logic for all calculated KPIs.

---
**[← Back to Main Project](../README.md)**