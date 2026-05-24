from mlxtend.frequent_patterns import apriori, association_rules

def recommend(df):
    from mlxtend.frequent_patterns import apriori, association_rules

    basket = df.groupby(['order_id', 'product_id'])['quantity'].sum().unstack().fillna(0)

    # convert to bool (fix warning luôn)
    basket = basket.applymap(lambda x: x > 0)

    frequent = apriori(basket, min_support=0.02, use_colnames=True)
    rules = association_rules(frequent, metric="lift", min_threshold=1)

    result = []

    for _, row in rules.head(10).iterrows():
        result.append({
            "antecedents": list(row["antecedents"]),   # 🔥 fix frozenset
            "consequents": list(row["consequents"]),   # 🔥 fix frozenset
            "support": float(row["support"]),
            "confidence": float(row["confidence"]),
            "lift": float(row["lift"])
        })

    return result