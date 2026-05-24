import pandas as pd
from app.database.db import engine_orders, engine_products
from app.database.queries import get_orders, get_order_items, get_products

def load_data(store_id):
    orders = pd.read_sql(get_orders(store_id), engine_orders)
    items = pd.read_sql(get_order_items(), engine_orders)
    products = pd.read_sql(get_products(), engine_products)

    df = items.merge(
        orders,
        left_on="order_id",
        right_on="id_order",
        how="inner"
    )

    df = df.merge(
        products,
        left_on="product_id",
        right_on="id_prod",
        how="inner"
    )

    if "created_at" not in df.columns:
        if "created_at_x" in df.columns:
            df["created_at"] = df["created_at_x"]
        elif "created_at_y" in df.columns:
            df["created_at"] = df["created_at_y"]
        else:
            raise Exception("Missing created_at")

    df["total"] = df["quantity"] * df["sale_price"]

    return df