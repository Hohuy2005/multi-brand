from sqlalchemy import create_engine
from dotenv import load_dotenv
import os

load_dotenv()

DB_PACKAGES_URL = os.getenv("DB_PACKAGES_URL")

engine_packages = create_engine(DB_PACKAGES_URL)