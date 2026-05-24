import pandas as pd
import numpy as np

def build_customer_features(master_df: pd.DataFrame):
    df = master_df.copy()

    print("CUSTOMER FEATURE COLUMNS:", df.columns.tolist())

    # Convert datetime
    df["created_at_payment"] = pd.to_datetime(df["created_at_payment"], errors="coerce")
    df["start_date"] = pd.to_datetime(df["start_date"], errors="coerce")
    df["end_date"] = pd.to_datetime(df["end_date"], errors="coerce")

    # Convert numeric
    df["amount"] = pd.to_numeric(df["amount"], errors="coerce").fillna(0)
    df["price"] = pd.to_numeric(df["price"], errors="coerce").fillna(0)

    today = pd.Timestamp.today()

    customer = df.groupby("user_id").agg(
        total_purchases=("contract_id", "nunique"),
        total_spent=("amount", "sum"),
        avg_spent=("amount", "mean"),
        distinct_packages=("package_id", "nunique"),
        avg_package_price=("price", "mean"),
        max_package_price=("price", "max"),
        first_purchase=("created_at_payment", "min"),
        last_purchase=("created_at_payment", "max"),
        active_contracts=("status_user_package", lambda x: (x == "active").sum())
    ).reset_index()

    customer["days_since_last_purchase"] = (
        today - customer["last_purchase"]
    ).dt.days.fillna(0)

    customer["customer_lifetime_days"] = (
        customer["last_purchase"] - customer["first_purchase"]
    ).dt.days.fillna(0)

    customer["purchase_frequency"] = (
        customer["total_purchases"] / customer["customer_lifetime_days"].replace(0, 1)
    )

    customer["segment_hint"] = pd.cut(
        customer["total_spent"],
        bins=[-1, 500000, 2000000, 999999999],
        labels=["low", "mid", "high"]
    )

    return customer