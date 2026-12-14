# Mobile Sales Analysis

An end-to-end analysis of mobile phone sales (Oct 2021 – Oct 2024) using **Python**, **PostgreSQL** and **Power BI**: from raw data cleaning to SQL analysis and an interactive dashboard.

---

## Problem Statement

Which brands, models, cities and customer groups drive revenue, and how do sales behave over time?

## Dataset

- **3,835** transactions across **19 cities**, **5 brands** and **15 phone models**
- Period: **9 Oct 2021 – 8 Oct 2024**
- Columns: transaction ID, date parts, day name, brand, mobile model, units sold, price per unit, customer name, customer age, city, payment method, customer ratings

## Tools Used

| Tool | Purpose |
|---|---|
| Python (pandas, numpy) in Google Colab | Data cleaning and feature creation |
| PostgreSQL (pgAdmin) | Business analysis with SQL |
| Power BI | Interactive dashboard |
| GitHub | Version control and portfolio |

## Data Cleaning (Python)

- Checked missing values, duplicate rows and duplicate transaction IDs (none found)
- Found that `Day Name` had **14 inconsistent values** (e.g. "Sat" and "Saturday") and standardised them to **7**
- Built a proper `Date` column and verified every `Day Name` matches the real weekday
- Fixed data types and validated units, price, ratings, age and date ranges
- Created new columns: `Revenue`, `Month Name`, `Quarter`, `Year-Month`, `Is Weekend`, `Age Group`, `Price Segment`, `Rating Category`

  Notebook: [`notebooks/mobile_sales_data_cleaning.ipynb`](notebooks/mobile_sales_data_cleaning.ipynb)

## SQL Analysis (PostgreSQL)

Queries answer questions such as:

- Revenue and units by brand, city, payment method and age group
- Year and quarter performance, and revenue by day of week
- Month-over-month growth (`LAG`)
- Best-selling model in each brand (`RANK`, CTEs)
- City share of revenue within each brand

 Queries: [`sql/mobile_sales_analysis.sql`](sql/mobile_sales_analysis.sql)

## Power BI Dashboard

![Dashboard](dashboard/dashboard_screenshot.png)

 File: [`dashboard/mobile_sales_dashboard.pbix`](dashboard/mobile_sales_dashboard.pbix)

## Key Findings

1. **Total revenue is about ₹76.9 Cr** from 19,150 units sold, with an average transaction value of about ₹2.0 lakh.
2. **Brand revenue is very evenly split.** Apple leads with about ₹16.2 Cr (21.0%), followed closely by Samsung (₹16.0 Cr), OnePlus (₹15.4 Cr), Vivo (₹15.0 Cr) and Xiaomi (₹14.4 Cr, 18.7%). No single brand dominates.
3. **Delhi and Mumbai are the biggest markets.** Delhi contributes about 26.5% of revenue and Mumbai about 16.5%, together **about 43%**. Every other city is under 4.5%.
4. **Premium phones drive half the revenue.** Phones priced above ₹50K bring in 50% of revenue and the ₹25K–50K segment brings in 40%, while budget phones (under ₹25K) contribute only 10%.
5. **Top models by revenue:** iPhone SE (₹5.96 Cr), OnePlus Nord (₹5.79 Cr) and Galaxy Note 20 (₹5.60 Cr). The lowest are Redmi 9, Vivo S1 and OnePlus 9, but the gaps between models are small.
6. **Payment methods are evenly spread.** UPI is slightly ahead at 26.4%, with debit card, credit card and cash each around 24–25%.
7. **Sales are fairly steady across the week.** Saturday (₹11.5 Cr) and Monday (₹11.4 Cr) are highest, and Wednesday (₹10.5 Cr) is lowest, a difference of under 10%.
8. **Customer ratings are almost the same for every brand** (about 3.65–3.72 out of 5), so ratings do not separate the brands.
9. **Data note:** Oct 2021 and Oct 2024 are partial months, so full years (2022 and 2023) are the fair comparison. They came in at about ₹26.2 Cr and ₹25.3 Cr.

## Recommendations

- **Focus marketing and stock on Delhi and Mumbai**, which account for about 43% of revenue, while testing growth campaigns in the smaller cities.
- **Prioritise mid-range and premium models**, since they generate about 90% of revenue.
- **Since brands perform so similarly, compete on offers, service and availability** rather than assuming one brand will outsell the others.
- **Offer all payment options**, as customers use UPI, cards and cash almost equally.

## Project Structure

```
mobile-sales-analysis/
├── data/
│   ├── Day_-_30_-_Mobile_Sales_Data.xlsx   # raw data
│   └── mobile_sales_cleaned.csv            # cleaned data
├── notebooks/
│   └── mobile_sales_data_cleaning.ipynb
├── sql/
│   └── mobile_sales_analysis.sql
├── dashboard/
│   ├── mobile_sales_dashboard.pbix
│   └── dashboard_screenshot.png
└── README.md
```

## How to Reproduce

1. Run the notebook in `notebooks/` in Google Colab to clean the raw data and export `mobile_sales_cleaned.csv`.
2. In PostgreSQL, create the `mobile_sales` table and import the cleaned CSV, then run the queries in `sql/mobile_sales_analysis.sql`.
3. Open the `.pbix` file in Power BI Desktop (or connect Power BI to your PostgreSQL database).

## What I Learned

- Cleaning data means checking quality, not just fixing errors; this dataset needed one real fix (`Day Name`) and a lot of validation.
- SQL window functions and CTEs are useful for growth and ranking analysis.
- Reading the data carefully (such as spotting partial months) prevents misleading conclusions.

## Author
KIRAN KUMARI PANDA.
