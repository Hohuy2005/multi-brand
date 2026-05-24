import pandas as pd
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler

def run_customer_segmentation(customer_df: pd.DataFrame):
    df = customer_df.copy()

    features = [
        "total_purchases",
        "total_spent",
        "avg_spent",
        "distinct_packages",
        "purchase_frequency",
        "days_since_last_purchase"
    ]

    X = df[features].fillna(0)

    scaler = StandardScaler()
    X_scaled = scaler.fit_transform(X)

    kmeans = KMeans(n_clusters=4, random_state=42, n_init=10)
    df["segment"] = kmeans.fit_predict(X_scaled)

    # Tính trung bình từng nhóm
    segment_summary = df.groupby("segment").agg({
        "total_spent": "mean",
        "total_purchases": "mean",
        "days_since_last_purchase": "mean",
        "user_id": "count"
    }).reset_index()

    segment_labels = {}

    for _, row in segment_summary.iterrows():
        seg = int(row["segment"])
        spent = row["total_spent"]
        purchases = row["total_purchases"]
        recency = row["days_since_last_purchase"]

        # Rule đặt tên dễ hiểu hơn
        if spent > 1000000 and purchases >= 2:
            segment_labels[seg] = "Core Customers"
        elif purchases >= 2 and recency < 60:
            segment_labels[seg] = "Active Buyers"
        elif recency < 30:
            segment_labels[seg] = "New Users"
        else:
            segment_labels[seg] = "Low Engagement"

    df["segment_name"] = df["segment"].map(segment_labels)

    return df, kmeans, scaler