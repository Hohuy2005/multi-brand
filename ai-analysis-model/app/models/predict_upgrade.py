import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier

def build_upgrade_dataset(master_df: pd.DataFrame):
    df = master_df.copy()

    # Chuyển kiểu dữ liệu
    df["created_at_payment"] = pd.to_datetime(df["created_at_payment"], errors="coerce")
    df["price"] = pd.to_numeric(df["price"], errors="coerce").fillna(0)

    # Sắp xếp theo user + thời gian
    df = df.sort_values(["user_id", "created_at_payment"])

    # Lấy package trước đó và giá trước đó
    df["prev_package_id"] = df.groupby("user_id")["package_id"].shift(1)
    df["prev_price"] = df.groupby("user_id")["price"].shift(1)

    # Chỉ giữ những dòng có lịch sử trước đó
    upgrade_df = df[df["prev_package_id"].notna()].copy()

    if upgrade_df.empty:
        print("No upgrade history found. upgrade_df is empty.")
        return upgrade_df


    upgrade_df["is_upgrade"] = (upgrade_df["price"] > upgrade_df["prev_price"]).astype(int)

    return upgrade_df


def train_upgrade_model(df: pd.DataFrame):
    df = df.copy()

    if df.empty:
        print("Upgrade dataset is empty. Skipping upgrade model.")
        df["upgrade_score"] = []
        df["upgrade_pred"] = []
        return df, None

    features = ["prev_price", "price"]

    X = df[features].fillna(0)
    y = df["is_upgrade"]

    print("Upgrade label distribution:")
    print(y.value_counts())

    if y.nunique() < 2:
        print(" Only one class found in upgrade label. Skipping real upgrade model.")
        df["upgrade_score"] = 0.0
        df["upgrade_pred"] = y
        return df, None

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=42, stratify=y
    )

    model = RandomForestClassifier(random_state=42)
    model.fit(X_train, y_train)

    df["upgrade_score"] = model.predict_proba(X)[:, 1]
    df["upgrade_pred"] = model.predict(X)

    return df, model







