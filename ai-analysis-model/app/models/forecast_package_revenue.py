import pandas as pd


def forecast_revenue_from_orders(master_df, periods=3):
    try:
        if master_df is None or master_df.empty:
            print(" forecast_revenue_from_orders: master_df rỗng")
            return {
                "historical": [],
                "forecast": []
            }

        print(" Running revenue forecast...")
        print("Available columns:", master_df.columns.tolist())

        df = master_df.copy()

        # =========================
        # 1. Chọn cột ngày
        # =========================
        date_col = None
        for col in ["created_at_payment", "created_at_user_package", "created_at_contract", "start_date"]:
            if col in df.columns:
                date_col = col
                break

        # =========================
        # 2. Chọn cột doanh thu
        # =========================
        revenue_col = None
        for col in ["amount", "price"]:
            if col in df.columns:
                revenue_col = col
                break

        if not date_col or not revenue_col:
            print(" forecast_revenue_from_orders: Không tìm thấy cột ngày / doanh thu")
            return {
                "historical": [],
                "forecast": []
            }

        # =========================
        # 3. Làm sạch dữ liệu
        # =========================
        df = df[[date_col, revenue_col]].copy()
        df[date_col] = pd.to_datetime(df[date_col], errors="coerce")
        df[revenue_col] = pd.to_numeric(df[revenue_col], errors="coerce")

        df = df.dropna(subset=[date_col, revenue_col])

        if df.empty:
            print(" forecast_revenue_from_orders: Không còn dữ liệu hợp lệ sau khi clean")
            return {
                "historical": [],
                "forecast": []
            }

        # =========================
        # 4. Group theo tháng
        # =========================
        df["month"] = df[date_col].dt.to_period("M").astype(str)

        monthly = (
            df.groupby("month")[revenue_col]
            .sum()
            .reset_index()
            .rename(columns={revenue_col: "revenue"})
        )

        if monthly.empty:
            print(" forecast_revenue_from_orders: monthly empty")
            return {
                "historical": [],
                "forecast": []
            }

        monthly["revenue"] = monthly["revenue"].astype(float)

        # =========================
        # 5. Historical
        # =========================
        historical = monthly.to_dict(orient="records")

        # =========================
        # 6. Forecast đơn giản
        # =========================
        last_3 = monthly["revenue"].tail(3)

        if len(last_3) == 0:
            avg_revenue = 0
        else:
            avg_revenue = float(last_3.mean())

        last_month = pd.Period(monthly["month"].iloc[-1], freq="M")

        forecast = []
        for i in range(1, periods + 1):
            next_month = (last_month + i).strftime("%Y-%m")
            forecast.append({
                "month": next_month,
                "revenue": round(avg_revenue, 2)
            })

        print(" Forecast generated successfully")

        return {
            "historical": historical,
            "forecast": forecast
        }

    except Exception as e:
        print(f" forecast_revenue_from_orders ERROR: {e}")
        return {
            "historical": [],
            "forecast": []
        }