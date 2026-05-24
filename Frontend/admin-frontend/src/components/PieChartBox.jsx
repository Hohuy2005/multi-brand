import { PieChart, Pie, Cell, Tooltip, ResponsiveContainer } from "recharts";

const COLORS = ["#22c55e", "#f59e0b", "#ef4444", "#3b82f6"];

export default function PieChartBox({ data }) {
  if (!data || data.length === 0) {
    return (
      <div className="bg-zinc-900 p-5 rounded-2xl border border-zinc-800 text-zinc-400">
        No data
      </div>
    );
  }

  const total = data.reduce((sum, d) => sum + d.value, 0);

  return (
    <div className="bg-zinc-900 p-5 rounded-2xl border border-zinc-800 shadow">
      {/* HEADER */}
      <h2 className="text-white mb-4 font-semibold">🧾 Order Status</h2>

      <div className="flex items-center gap-6">
        {/* CHART */}
        <div className="w-[60%] h-[250px] relative">
          <ResponsiveContainer>
            <PieChart>
              <Pie
                data={data}
                dataKey="value"
                nameKey="name"
                innerRadius={65}
                outerRadius={90}
                paddingAngle={4}
                stroke="none"
              >
                {data.map((_, index) => (
                  <Cell key={index} fill={COLORS[index % COLORS.length]} />
                ))}
              </Pie>

              <Tooltip
                contentStyle={{
                  backgroundColor: "#18181b",
                  border: "1px solid #27272a",
                  borderRadius: "10px",
                  color: "#fff",
                }}
              />
            </PieChart>
          </ResponsiveContainer>

          {/* CENTER TEXT */}
          <div className="absolute inset-0 flex flex-col items-center justify-center pointer-events-none">
            <div className="text-zinc-400 text-xs">Total</div>
            <div className="text-white text-xl font-bold">{total}</div>
          </div>
        </div>

        {/* LEGEND CUSTOM */}
        <div className="flex-1 space-y-3">
          {data.map((item, i) => {
            const percent = ((item.value / total) * 100).toFixed(1);

            return (
              <div
                key={i}
                className="flex items-center justify-between text-sm"
              >
                <div className="flex items-center gap-2">
                  <div
                    className="w-3 h-3 rounded-full"
                    style={{
                      backgroundColor: COLORS[i % COLORS.length],
                    }}
                  />
                  <span className="text-zinc-300">{item.name}</span>
                </div>

                <div className="text-zinc-400">
                  {item.value} ({percent}%)
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}
