def product_performance(df):
    if df.empty:
        return [], []

    grouped = df.groupby("name")["total"].sum().reset_index()

    top = grouped.sort_values(by="total", ascending=False).head(5)
    bottom = grouped.sort_values(by="total", ascending=True).head(5)

    top = [{"name": r["name"], "total": float(r["total"])} for _, r in top.iterrows()]
    bottom = [{"name": r["name"], "total": float(r["total"])} for _, r in bottom.iterrows()]

    return top, bottom