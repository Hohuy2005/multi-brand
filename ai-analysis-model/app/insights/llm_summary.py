def generate_admin_summary(package_metrics, transitions, customer_segments, insights):
    summary_lines = []

    # 1. Tổng quan package mạnh nhất
    if not package_metrics.empty:
        top_revenue_pkg = package_metrics.sort_values("total_revenue", ascending=False).iloc[0]
        weakest_pkg = package_metrics.sort_values("total_orders", ascending=True).iloc[0]

        summary_lines.append(
            f"Gói mang lại doanh thu cao nhất hiện tại là '{top_revenue_pkg['name']}', "
            f"cho thấy đây là lựa chọn có giá trị thương mại tốt nhất."
        )

        summary_lines.append(
            f"Gói có số lượt mua thấp nhất là '{weakest_pkg['name']}', "
            f"đây có thể là dấu hiệu cho thấy mức giá hoặc quyền lợi của gói này chưa đủ hấp dẫn."
        )

    # 2. Insight về customer segment
    if "segment" in customer_segments.columns:
        segment_counts = customer_segments["segment"].value_counts().to_dict()
        summary_lines.append(
            f"Hệ thống hiện đang phân bổ khách hàng theo các nhóm hành vi như sau: {segment_counts}. "
            f"Điều này giúp admin hiểu rõ hơn về mức độ nhạy giá và khả năng chi tiêu của người dùng."
        )

    # 3. Insight về transition
    if not transitions.empty:
        top_transition = transitions.sort_values("transition_count", ascending=False).iloc[0]
        summary_lines.append(
            f"Hành vi chuyển gói phổ biến nhất là từ '{top_transition['name']}' "
            f"sang '{top_transition['next_package_name']}', cho thấy đây là lộ trình nâng cấp tự nhiên nhất của người dùng."
        )

    # 4. Kết luận từ business rules
    if insights:
        summary_lines.append("Các kết luận chính từ AI/analytics:")
        for item in insights:
            summary_lines.append(f"- {item}")

    # 5. Recommendation cuối
    summary_lines.append(
        "Khuyến nghị: admin nên ưu tiên đánh giá lại gói có hiệu suất thấp, "
        "đồng thời xem xét điều chỉnh giá hoặc bổ sung một gói trung gian nếu dữ liệu cho thấy người dùng chưa sẵn sàng nâng cấp trực tiếp lên gói cao hơn."
    )

    return "\n".join(summary_lines)