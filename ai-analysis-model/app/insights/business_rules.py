def recommend_pricing_action(package_metrics, transitions, segmented_df):
    insights = []

    # Nếu không có dữ liệu package
    if package_metrics is None or package_metrics.empty:
        insights.append("Chưa có đủ dữ liệu gói dịch vụ để đưa ra insight.")
        return insights

    # Nếu chỉ có 1 package -> không nên so sánh thấp nhất/cao nhất
    if len(package_metrics) == 1:
        pkg = package_metrics.iloc[0]

        insights.append(
            f"Gói {pkg['name']} hiện có {int(pkg['total_orders'])} lượt mua "
            f"và mang về doanh thu {int(pkg['total_revenue']):,} VNĐ."
        )

        insights.append(
            f"Tỷ lệ chuyển đổi hiện tại của gói {pkg['name']} là "
            f"{pkg['conversion_strength']:.2f}."
        )

    else:
        # Gói bán ít nhất
        low_orders_pkg = package_metrics.sort_values("total_orders", ascending=True).iloc[0]
        insights.append(
            f"Gói {low_orders_pkg['name']} có số lượt mua thấp nhất, "
            f"cần xem lại giá hoặc quyền lợi."
        )

        # Gói doanh thu cao nhất
        top_revenue_pkg = package_metrics.sort_values("total_revenue", ascending=False).iloc[0]
        insights.append(
            f"Gói {top_revenue_pkg['name']} đang mang lại doanh thu cao nhất cho hệ thống."
        )

        # Gói có conversion mạnh nhất
        top_conversion_pkg = package_metrics.sort_values("conversion_strength", ascending=False).iloc[0]
        insights.append(
            f"Gói {top_conversion_pkg['name']} có hiệu suất chuyển đổi tốt nhất."
        )

    # Transition insight
    if transitions is not None and not transitions.empty:
        top_transition = transitions.sort_values("count", ascending=False).iloc[0]
        insights.append(
            f"Xu hướng phổ biến nhất là khách hàng chuyển từ "
            f"{top_transition['from_package']} → {top_transition['to_package']}."
        )
    else:
        insights.append("Hiện chưa có đủ dữ liệu để phân tích hành vi nâng cấp gói.")

    # Segment insight
    if segmented_df is not None and not segmented_df.empty and "segment_name" in segmented_df.columns:
        segment_counts = segmented_df["segment_name"].value_counts().to_dict()
        segment_text = ", ".join([f"{k}: {v}" for k, v in segment_counts.items()])
        insights.append(f"Phân khúc khách hàng hiện tại: {segment_text}")
    else:
        insights.append("Chưa đủ dữ liệu để phân nhóm khách hàng.")

    return insights