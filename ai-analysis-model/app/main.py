from app.transform.merge_data import build_master_dataset
from app.transform.feature_engineering import build_customer_features
from app.transform.package_analytics import build_package_metrics
from app.models.segment_customers import run_customer_segmentation
from app.models.forecast_package_revenue import forecast_revenue_from_orders
from app.insights.business_rules import recommend_pricing_action
from app.services.ai_insight import generate_ai_insight

import pandas as pd


def run_full_analysis():
    print(" Loading & merging data...")
    master_df = build_master_dataset()

    # =========================
    # CUSTOMER FEATURES
    # =========================
    print(" Building customer features...")
    customer_df = build_customer_features(master_df)

    # =========================
    # PACKAGE METRICS (UPGRADE)
    # =========================
    print(" Building package analytics...")
    package_metrics = build_package_metrics(master_df)

    if not package_metrics.empty:
        package_metrics["revenue_share"] = (
            package_metrics["total_revenue"] /
            package_metrics["total_revenue"].sum()
        )

        package_metrics["rank_revenue"] = (
            package_metrics["total_revenue"]
            .rank(ascending=False)
        )

    # =========================
    # SEGMENTATION
    # =========================
    print(" Running customer segmentation...")
    segmented_df, kmeans_model, scaler = run_customer_segmentation(customer_df)

    segment_summary = (
        segmented_df.groupby(["segment", "segment_name"])
        .size()
        .reset_index(name="users")
        .sort_values("users", ascending=False)
    )

    # =========================
    # FORECAST (UPGRADE)
    # =========================
    print(" Forecasting revenue...")
    revenue_forecast = forecast_revenue_from_orders(master_df)

    # =========================
    # RULE-BASED INSIGHT
    # =========================
    print(" Generating rule-based insights...")
    insights = recommend_pricing_action(
        package_metrics,
        None,  # ❌ bỏ transitions
        segmented_df
    )

    # =========================
    # 🔥 AI INSIGHT (GROQ)
    # =========================
    print(" Generating AI insights (Groq)...")

    ai_summary = generate_ai_insight({
        "packages": package_metrics.to_dict(orient="records"),
        "segments": segment_summary.to_dict(orient="records"),
        "revenue": revenue_forecast
    })

    # =========================
    # FINAL RESULT
    # =========================
    result = {
        "package_metrics": package_metrics.to_dict(orient="records"),
        "customer_segments": segment_summary.to_dict(orient="records"),
        "insights": insights,
        "ai_summary": ai_summary,  # 🔥 NEW
        "revenue_forecast": revenue_forecast
    }

    return result