export default function StatCard({
  label,
  value,
  delta,
  icon,
  accent = "brand",
}) {
  const accentMap = {
    brand: "bg-blue-100 text-blue-700 dark:bg-blue-900/40 dark:text-blue-300",
    emerald:
      "bg-emerald-100 text-emerald-700 dark:bg-emerald-900/40 dark:text-emerald-300",
    violet:
      "bg-violet-100 text-violet-700 dark:bg-violet-900/40 dark:text-violet-300",
    orange:
      "bg-orange-100 text-orange-700 dark:bg-orange-900/40 dark:text-orange-300",
  };

  return (
    <div className="group rounded-2xl bg-white dark:bg-zinc-900 border border-zinc-200 dark:border-zinc-800 p-4 shadow-soft hover:shadow-lg transition-base">
      <div className="flex items-center justify-between">
        <div>
          <p className="text-xs text-zinc-500 dark:text-zinc-400">{label}</p>

          <h3 className="text-2xl font-semibold text-zinc-900 dark:text-zinc-100 mt-1">
            {value}
          </h3>

          {/* ✅ FIX delta crash */}
          {delta && (
            <p
              className={`mt-2 text-xs ${
                delta.startsWith("+") ? "text-emerald-600" : "text-red-600"
              }`}
            >
              {delta}
            </p>
          )}
        </div>

        {/* ✅ FIX tailwind dynamic */}
        <div
          className={`h-12 w-12 rounded-xl flex items-center justify-center ${
            accentMap[accent] || accentMap.brand
          }`}
        >
          {icon}
        </div>
      </div>
    </div>
  );
}
