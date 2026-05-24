import pandas as pd
import numpy as np
from sklearn.linear_model import LinearRegression

def forecast_revenue(df):
    if df.empty:
        return {"forecast": 0}

    df["date"] = pd.to_datetime(df["created_at"], errors="coerce")
    df = df.dropna(subset=["date"])

    if df.empty:
        return {"forecast": 0}

    df_group = df.groupby("date")["total"].sum().reset_index()

    X = np.arange(len(df_group)).reshape(-1, 1)
    y = df_group["total"].values

    if len(X) < 2:
        return {"forecast": float(y[0]) if len(y) else 0}

    model = LinearRegression()
    model.fit(X, y)

    pred = model.predict([[len(X)]])[0]

    return {
        "forecast": float(pred),
        "history": [float(v) for v in y.tolist()]
    }