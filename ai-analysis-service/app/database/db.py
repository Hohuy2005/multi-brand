from sqlalchemy import create_engine
from app.config import DB_CUSTOMERS_URL, DB_PRODUCTS_URL, DB_ORDERS_URL

# Tạo engine cho từng service
engine_customers = create_engine(DB_CUSTOMERS_URL)
engine_products = create_engine(DB_PRODUCTS_URL)
engine_orders = create_engine(DB_ORDERS_URL)