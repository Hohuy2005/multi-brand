from fastapi import FastAPI
from app.main import run_full_analysis

app = FastAPI(title="AI Analytics Service")

@app.get("/")
def root():
    return {"message": "AI Analytics Service is running 🚀"}

@app.get("/dashboard/summary")
def dashboard_summary():
    result = run_full_analysis()
    return {
        "insights": result["insights"],
        "ai_summary": result["ai_summary"],  # 🔥 NEW
        "package_metrics": result["package_metrics"]
    }

@app.get("/dashboard/customers")
def dashboard_customers():
    result = run_full_analysis()
    return {
        "customer_segments": result["customer_segments"]
    }

@app.get("/dashboard/forecast")
def dashboard_forecast():
    result = run_full_analysis()
    return result["revenue_forecast"]