-- Customer Retention and Churn Analysis
-- Table name assumed: subscriptions
-- Columns: customer_id, created_date, canceled_date, subscription_cost, subscription_interval, was_subscription_paid

-- 1. Create an analysis base table
CREATE TABLE subscription_analysis_base AS
SELECT
    customer_id,
    created_date,
    canceled_date,
    subscription_cost,
    subscription_interval,
    was_subscription_paid,
    CASE
        WHEN canceled_date IS NULL THEN 'Active'
        ELSE 'Churned'
    END AS status,
    COALESCE(canceled_date, DATE '2023-09-08') AS end_date,
    COALESCE(canceled_date, DATE '2023-09-08') - created_date AS duration_days
FROM subscriptions;

-- 2. Active vs churned subscriptions
SELECT
    status,
    COUNT(*) AS subscriptions,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS share_of_total
FROM subscription_analysis_base
GROUP BY status;

-- 3. Churn by payment status
SELECT
    was_subscription_paid,
    COUNT(*) AS subscriptions,
    SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) AS churned_subscriptions,
    ROUND(SUM(CASE WHEN status = 'Churned' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS churn_rate
FROM subscription_analysis_base
GROUP BY was_subscription_paid;

-- 4. Monthly new subscriptions and cancellations
SELECT
    DATE_TRUNC('month', created_date) AS month,
    COUNT(*) AS new_subscriptions
FROM subscription_analysis_base
GROUP BY 1
ORDER BY 1;

SELECT
    DATE_TRUNC('month', canceled_date) AS month,
    COUNT(*) AS cancellations
FROM subscription_analysis_base
WHERE canceled_date IS NOT NULL
GROUP BY 1
ORDER BY 1;

-- 5. Early churn within 30 and 60 days
SELECT
    COUNT(*) AS churned_subscriptions,
    SUM(CASE WHEN duration_days <= 30 THEN 1 ELSE 0 END) AS churned_within_30_days,
    SUM(CASE WHEN duration_days <= 60 THEN 1 ELSE 0 END) AS churned_within_60_days
FROM subscription_analysis_base
WHERE status = 'Churned';
