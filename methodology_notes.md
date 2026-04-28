# Methodology Notes

## What I analyzed

This project uses a fictional streaming subscription dataset. Each row is one subscription record.

## Key definitions

- Active: canceled_date is blank
- Churned: canceled_date is filled in
- Duration: canceled_date minus created_date, or analysis end date minus created_date for active subscriptions
- Retention: the share of subscriptions that remain active after a certain number of months

## Why this matters

Subscription businesses need users to stay long enough to recover acquisition costs and build recurring revenue. Churn analysis helps identify when users leave and what actions might reduce cancellations.

## Main analysis steps

1. Cleaned date fields.
2. Created status and duration fields.
3. Calculated active vs churned subscriptions.
4. Built monthly new subscription and cancellation trends.
5. Built retention curve and cohort retention views.
6. Compared churn by payment status.
7. Created recommendations from the findings.
