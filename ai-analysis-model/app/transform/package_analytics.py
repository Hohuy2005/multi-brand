import pandas as pd

def build_package_metrics(master_df: pd.DataFrame):
    df = master_df.copy()
    df["amount"] = pd.to_numeric(df["amount"], errors="coerce").fillna(0)

    package_metrics = df.groupby(["package_id", "name"]).agg(
        total_orders=("contract_id", "nunique"),
        unique_buyers=("user_id", "nunique"),
        total_revenue=("amount", "sum"),
        avg_revenue_per_user=("amount", "mean")
    ).reset_index()

    package_metrics["conversion_strength"] = (
        package_metrics["unique_buyers"] / package_metrics["unique_buyers"].sum()
    )

    return package_metrics