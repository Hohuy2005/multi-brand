from sqlalchemy import create_engine
from dotenv import load_dotenv
import os

load_dotenv()

DB_PAYMENTS_URL = os.getenv("DB_PAYMENTS_URL")

engine_payments = create_engine(DB_PAYMENTS_URL)