import os
from dotenv import load_dotenv

load_dotenv()

DB_CUSTOMERS_URL = os.getenv("DB_CUSTOMERS_URL")
DB_PRODUCTS_URL = os.getenv("DB_PRODUCTS_URL")
DB_ORDERS_URL = os.getenv("DB_ORDERS_URL")