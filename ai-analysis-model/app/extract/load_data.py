from sqlalchemy import create_engine
import pandas as pd
import os
from dotenv import load_dotenv

load_dotenv()

engine_users = create_engine(os.getenv("DB_USERS_URL"))
engine_packages = create_engine(os.getenv("DB_PACKAGES_URL"))
engine_payments = create_engine(os.getenv("DB_PAYMENTS_URL"))


def load_users():
    query = """
        SELECT 
            id AS id_user,
            full_name,
            email,
            created_at AS created_at_user,
            is_active AS is_active_user
        FROM users
    """
    return pd.read_sql(query, engine_users)


def load_packages():
    query = """
        SELECT 
            id AS id_package,
            name,
            price,
            price_text,
            description,
            is_highlight,
            is_active AS is_active_package,
            created_at AS created_at_package
        FROM packages
        WHERE is_active = true
    """
    return pd.read_sql(query, engine_packages)


def load_user_packages():
    query = """
        SELECT 
            id AS id_user_package,
            user_id,
            package_id,
            status AS status_user_package,
            start_date,
            end_date,
            contract_id,
            created_at AS created_at_user_package
        FROM user_packages
    """
    return pd.read_sql(query, engine_packages)


def load_package_features():
    query = """
        SELECT 
            package_id,
            feature_text
        FROM package_features
    """
    return pd.read_sql(query, engine_packages)


def load_payments():
    query = """
        SELECT 
            id AS id_payment,
            order_id,
            contract_id,
            amount,
            status AS status_payment,
            method,
            created_at AS created_at_payment
        FROM payments
        WHERE status = 'SUCCESS'
    """
    return pd.read_sql(query, engine_payments)


def load_contracts():
    query = """
        SELECT 
            id AS id_contract,
            created_by,
            status AS status_contract,
            created_at AS created_at_contract
        FROM contracts
    """
    return pd.read_sql(query, engine_payments)