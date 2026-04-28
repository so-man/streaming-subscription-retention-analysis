import pandas as pd
import numpy as np

# Update this path if needed
path = 'data/raw/Subscription Cohort Analysis Data.csv'
df = pd.read_csv(path, encoding='utf-8-sig')

df['created_date'] = pd.to_datetime(df['created_date'])
df['canceled_date'] = pd.to_datetime(df['canceled_date'])
analysis_end = max(df['created_date'].max(), df['canceled_date'].max())

df['status'] = np.where(df['canceled_date'].notna(), 'Churned', 'Active')
df['end_date'] = df['canceled_date'].fillna(analysis_end)
df['duration_days'] = (df['end_date'] - df['created_date']).dt.days

summary = df.groupby('status').agg(
    subscriptions=('customer_id', 'size'),
    avg_duration_days=('duration_days', 'mean'),
    median_duration_days=('duration_days', 'median')
)
summary['share'] = summary['subscriptions'] / len(df)
print(summary)

paid_summary = df.groupby('was_subscription_paid').agg(
    subscriptions=('customer_id', 'size'),
    churned=('status', lambda s: (s == 'Churned').sum())
)
paid_summary['churn_rate'] = paid_summary['churned'] / paid_summary['subscriptions']
print(paid_summary)
