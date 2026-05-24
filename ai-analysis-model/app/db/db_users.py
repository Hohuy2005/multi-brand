from sqlalchemy import create_engine
from dotenv import load_dotenv
import os

load_dotenv()

DB_USERS_URL = os.getenv("DB_USERS_URL")

engine_users = create_engine(DB_USERS_URL)