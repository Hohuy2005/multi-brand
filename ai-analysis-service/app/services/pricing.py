import numpy as np
import pandas as pd
from sklearn.linear_model import LinearRegression


def pricing_strategy(df):
    if df.empty:
        return []

    results = []

    for product_name, group in df.groupby("name"):
        try:
            # ====== DATA ======
            prices = group["sale_price"].values.reshape(-1, 1)
            qty = group["quantity"].values

            # nếu data quá ít → skip
            if len(prices) < 3:
                results.append({
                    "name": product_name,
                    "suggestion": "Giữ giá"
                })
                continue

            # ====== TRAIN MODEL ======
            model = LinearRegression()
            model.fit(prices, qty)

            current_price = np.mean(prices)

            # ====== TEST PRICE RANGE ======
            test_prices = np.linspace(
                current_price * 0.8,
                current_price * 1.2,
                10
            )

            best_price = current_price
            best_revenue = 0

            for p in test_prices:
                predicted_qty = model.predict([[p]])[0]

                # tránh âm
                predicted_qty = max(predicted_qty, 0)

                revenue = p * predicted_qty

                if revenue > best_revenue:
                    best_revenue = revenue
                    best_price = p

            # ====== DECISION ======
            diff = (best_price - current_price) / current_price

            if diff > 0.05:
                suggestion = "Tăng giá"
            elif diff < -0.05:
                suggestion = "Giảm giá"
            else:
                suggestion = "Giữ giá"

            results.append({
                "name": product_name,
                "suggestion": suggestion,
                "current_price": float(current_price),
                "optimal_price": float(best_price),
                "expected_revenue": float(best_revenue)
            })

        except Exception as e:
            print("PRICING ERROR:", e)
            results.append({
                "name": product_name,
                "suggestion": "Giữ giá"
            })

    return results