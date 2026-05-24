from fastapi import APIRouter
from app.services.data_loader import load_data
from app.services.analytics import product_performance
from app.services.pricing import pricing_strategy
from app.services.forecasting import forecast_revenue
from app.services.ai_service import generate_insight
from app.services.recommendation import recommend

router = APIRouter()

@router.get("/dashboard/{store_id}")
def dashboard(store_id: int):
    df = load_data(store_id)

    # analytics
    top, bottom = product_performance(df)
    pricing = pricing_strategy(df)
    forecast = forecast_revenue(df)
    rules = recommend(df)

    # KPI
    total_revenue = float(df["total"].sum())
    total_orders = int(df["order_id"].nunique())
    avg_order = total_revenue / total_orders if total_orders else 0

    kpis = {
        "total_revenue": total_revenue,
        "total_orders": total_orders,
        "avg_order": avg_order
    }

    # alerts
    alerts = []
    if top:
        alerts.append(f"🔥 Best seller: {top[0]['name']}")

    # trend signal (AI sẽ hiểu)
    trend_signal = 0
    if forecast.get("history"):
        avg = sum(forecast["history"]) / len(forecast["history"])
        trend_signal = forecast["forecast"] - avg

    # charts
    area = df.groupby("created_at")["total"].sum().reset_index()
    area_data = [{"x": str(r["created_at"]), "y": float(r["total"])} for _, r in area.iterrows()]

    product_stats = df.groupby("name").size().reset_index(name="value").sort_values(by="value", ascending=False)
    top_products = product_stats.head(5)
    others = product_stats.iloc[5:]["value"].sum()

    pie_data = top_products.to_dict(orient="records")
    if others > 0:
        pie_data.append({"name": "Others", "value": int(others)})

    # AI summary (semantic)
    summary = {
        "kpis": kpis,
        "top_products": top,
        "worst_products": bottom,
        "revenue": {
            "forecast": forecast.get("forecast", 0),
            "history": forecast.get("history", [])
        },
        "pricing": pricing,
        "alerts": alerts,
        "recommendations": rules[:5],
        "trend_signal": trend_signal,
        "meta": {
            "store_type": "F&B",
            "currency": "VND"
        }
    }

    ai_insight = generate_insight(summary)

    return {
        "kpis": kpis,
        "alerts": alerts,
        "charts": {
            "bars": top,
            "area": area_data,
            "pie": pie_data
        },
        "pricing": pricing,
        "aiInsight": ai_insight
    }