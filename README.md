# Customer Retention and Churn Analysis for a Streaming Video Platform

## Project overview

This project analyzes a fictional streaming video subscription dataset from Maven Analytics. The goal is to understand why customers cancel, where churn happens in the customer lifecycle, and what the business can do to improve retention.

The dataset is public domain and fictional, so it is safe to use for portfolio purposes.

## Business question

Why are customers leaving after subscribing, and how can the business improve retention?

## Tools used

- Excel for workbook and charts
- Python for data cleaning, analysis, and visualizations
- SQL examples for reproducible analysis logic
- Word and PDF for the final case study report

## Dataset

- Records analyzed: 3,069 subscription records
- Unique customers: 2,877
- Date range: 2022-09-01 to 2023-09-08
- Subscription price: $39 per month
- Source: Maven Analytics Data Playground
- License: Public domain

## How I defined churn

A subscription is counted as churned if `canceled_date` is filled in.

A subscription is counted as active if `canceled_date` is blank.

## Key findings

1. Overall churn is high. 2,004 out of 3,069 subscription records are churned, giving a churn rate of 65.3%.
2. Churn happens early. 1,294 churned subscriptions canceled within 60 days.
3. Retention falls quickly. Month 1 retention is 76.1%, month 3 retention is 42.0%, and month 6 retention is 23.3%.
4. Payment status is a strong churn signal. Unpaid subscriptions have a 92.5% churn rate compared with 64.1% for paid subscriptions.
5. The active base is still growing, but retention needs improvement. Active subscriptions reached 1,065 by the analysis end date.

## Recommendations

1. Improve the first 30 days of onboarding.
2. Add a payment recovery flow for failed or unpaid subscriptions.
3. Trigger retention campaigns around days 20 to 45.
4. Track cohort retention every month.
5. Test onboarding nudges and personalized content recommendations.

## Files in this project

```text
streaming_retention_project/
|-- data/
|   |-- raw/
|   |-- processed/
|-- charts/
|-- excel/
|-- report/
|-- sql/
|-- scripts/
|-- profile_assets/
|-- tables/
```

## How to explain this project in interviews

I analyzed a subscription dataset to understand customer churn. I defined churn using the cancellation date, created duration fields, and built monthly and cohort views. The main finding was that churn happens early in the customer lifecycle, especially within the first 60 days. I also found that unpaid subscriptions churn at a much higher rate. Based on that, I recommended stronger onboarding, payment recovery, and early lifecycle retention campaigns.
