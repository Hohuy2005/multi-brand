from app.extract.load_data import (
    load_users,
    load_packages,
    load_user_packages,
    load_payments,
    load_contracts
)

def build_master_dataset():
    users = load_users()
    packages = load_packages()
    user_packages = load_user_packages()
    payments = load_payments()
    contracts = load_contracts()

    # 1) user_packages + packages
    df = user_packages.merge(
        packages,
        left_on="package_id",
        right_on="id_package",
        how="left"
    )

    # 2) + contracts
    df = df.merge(
        contracts,
        left_on="contract_id",
        right_on="id_contract",
        how="left"
    )

    # 3) + users
    df = df.merge(
        users,
        left_on="user_id",
        right_on="id_user",
        how="left"
    )

    # 4) + payments
    df = df.merge(
        payments,
        on="contract_id",
        how="left"
    )

    print(" MASTER DATASET COLUMNS:", df.columns.tolist())
    return df