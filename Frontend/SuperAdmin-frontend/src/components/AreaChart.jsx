export default function AreaChart({ data = [] }) {
  if (!data || data.length === 0) {
    return (
      <div className="rounded-2xl bg-white dark:bg-zinc-900 border border-zinc-200 dark:border-zinc-800 p-4 shadow-soft">
        <div className="flex items-center justify-between mb-2">
          <h4 className="text-sm font-medium text-zinc-900 dark:text-zinc-100">
            Doanh thu tuần
          </h4>
          <span className="text-xs text-zinc-500 dark:text-zinc-400">VNĐ</span>
        </div>
        <div className="h-40 flex items-center justify-center text-sm text-zinc-500 dark:text-zinc-400">
          Chưa có dữ liệu biểu đồ
        </div>
      </div>
    );
  }

  // =========================
  // 1) Lấy max revenue để scale
  // =========================
  const maxRevenue = Math.max(...data.map((d) => Number(d.revenue || 0)), 1);

  // =========================
  // 2) Convert data -> {x, y}
  // =========================
  const points = data.map((d, i) => {
    const x = data.length === 1 ? 50 : (i / (data.length - 1)) * 100;
    const y = (Number(d.revenue || 0) / maxRevenue) * 80 + 10;
    // +10 để không dính sát đáy, max lên khoảng 90
    return {
      x,
      y,
      label: d.name || "N/A",
      value: Number(d.revenue || 0),
    };
  });

  const path = points
    .map((d, i) => `${i === 0 ? "M" : "L"} ${d.x} ${100 - d.y}`)
    .join(" ");

  const gradientId = "grad1";

  return (
    <div className="rounded-2xl bg-white dark:bg-zinc-900 border border-zinc-200 dark:border-zinc-800 p-4 shadow-soft">
      <div className="flex items-center justify-between mb-4">
        <h4 className="text-sm font-medium text-zinc-900 dark:text-zinc-100">
          Doanh thu
        </h4>
        <span className="text-xs text-zinc-500 dark:text-zinc-400">VNĐ</span>
      </div>

      <svg viewBox="0 0 100 100" className="w-full h-48 overflow-visible">
        <defs>
          <linearGradient id={gradientId} x1="0" y1="0" x2="0" y2="1">
            <stop offset="0%" stopColor="#2f76ff" stopOpacity="0.35" />
            <stop offset="100%" stopColor="#2f76ff" stopOpacity="0" />
          </linearGradient>
        </defs>

        {/* Fill Area */}
        <path d={`${path} L 100 100 L 0 100 Z`} fill={`url(#${gradientId})`} />

        {/* Line */}
        <path d={path} fill="none" stroke="#2f76ff" strokeWidth="1.8" />

        {/* Points */}
        {points.map((p, idx) => (
          <g key={idx}>
            <circle cx={p.x} cy={100 - p.y} r="1.8" fill="#2f76ff" />
          </g>
        ))}
      </svg>

      {/* Labels dưới chart */}
      <div className="mt-3 grid grid-cols-3 md:grid-cols-5 gap-2 text-xs text-zinc-500 dark:text-zinc-400">
        {points.map((p, idx) => (
          <div key={idx} className="text-center truncate">
            {p.label}
          </div>
        ))}
      </div>
    </div>
  );
}
