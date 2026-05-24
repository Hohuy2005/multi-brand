import pandas as pd
from sklearn.linear_model import LinearRegression
import joblib

def train_revenue_model(df):
    df["date"] = pd.to_datetime(df["created_at"])

    revenue = df.groupby(df["date"].dt.date)["total_amount"].sum().reset_index()

    revenue["day"] = range(len(revenue))

    X = revenue[["day"]]
    y = revenue["total_amount"]

    model = LinearRegression()
    model.fit(X, y)

    joblib.dump(model, "app/models/saved_model.pkl")

    return model