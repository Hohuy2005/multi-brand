import { useEffect, useState } from "react";
import { jwtDecode } from "jwt-decode";
import axios from "axios";
import { API } from "../../api/config";

import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  Tooltip,
  ResponsiveContainer,
  PieChart,
  Pie,
  Cell,
} from "recharts";

export default function Dashboard() {
  const [data, setData] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const token = localStorage.getItem("token");

    if (token) {
      const decoded = jwtDecode(token);
      const storeId = decoded.store_id;

      axios
        .get(API.GET_DASHBOARD(storeId))
        .then((res) => setData(res.data || {}))
        .catch(() => setData({}))
        .finally(() => setLoading(false));
    }
  }, []);

  const COLORS = ["#6366f1", "#22c55e", "#facc15", "#ef4444", "#a855f7"];

  const formatMoney = (num) => {
    if (!num) return "0";
    if (num >= 1_000_000_000) return (num / 1_000_000_000).toFixed(1) + "B";
    if (num >= 1_000_000) return (num / 1_000_000).toFixed(1) + "M";
    if (num >= 1_000) return (num / 1_000).toFixed(1) + "K";
    return num;
  };

  const isEmpty = !data || !data.kpis || Object.keys(data.kpis).length === 0;

  // ✅ AI Insight JSON (NO PARSE)
  const insight = data?.aiInsight || {
    insights: [],
    problems: [],
    actions: [],
  };

  const hasInsight =
    insight.insights?.length ||
    insight.problems?.length ||
    insight.actions?.length;

  // 🔄 Loading
  if (loading) {
    return (
      <div className="bg-black text-white flex items-center justify-center h-screen">
        <div className="animate-pulse text-zinc-400">Loading dashboard...</div>
      </div>
    );
  }

  // 🚀 Store mới
  if (isEmpty) {
    return (
      <div className="bg-gradient-to-br from-zinc-900 to-black text-white min-h-screen flex flex-col items-center justify-center space-y-6">
        <h2 className="text-3xl font-bold">🚀 Welcome to your Store</h2>
        <p className="text-zinc-400 text-center max-w-md">
          You don’t have any data yet. Start selling to unlock analytics & AI
          insights.
        </p>
      </div>
    );
  }

  return (
    <div className="bg-gradient-to-br from-zinc-900 to-black text-white min-h-screen p-6 space-y-6">
      {/* HEADER */}
      <div>
        <h1 className="text-2xl font-bold">Dashboard</h1>
        <p className="text-zinc-400 text-sm">
          AI-powered business analytics 🚀
        </p>
      </div>

      {/* KPI */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {Object.entries(data.kpis || {}).map(([key, value], i) => (
          <div
            key={i}
            className="bg-zinc-800 p-4 rounded-2xl shadow hover:scale-[1.03] transition"
          >
            <p className="text-sm text-zinc-400 capitalize">{key}</p>
            <h2 className="text-2xl font-bold mt-1">
              {key.includes("revenue") ? formatMoney(value) + " VND" : value}
            </h2>
          </div>
        ))}
      </div>

      {/* 🤖 AI INSIGHT (SaaS UI) */}
      {hasInsight ? (
        <div className="bg-zinc-900 border border-zinc-700 p-6 rounded-2xl shadow space-y-6">
          <h3 className="text-lg font-semibold">🤖 AI Insights</h3>

          {/* INSIGHTS */}
          {insight.insights?.length > 0 && (
            <div>
              <h4 className="text-green-400 mb-2">🔥 Key Insights</h4>
              <div className="space-y-2">
                {insight.insights.map((item, i) => (
                  <div
                    key={i}
                    className="bg-green-500/10 border border-green-500/20 p-3 rounded-lg text-sm"
                  >
                    {item}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* PROBLEMS */}
          {insight.problems?.length > 0 && (
            <div>
              <h4 className="text-yellow-400 mb-2">⚠️ Problems</h4>
              <div className="space-y-2">
                {insight.problems.map((item, i) => (
                  <div
                    key={i}
                    className="bg-yellow-500/10 border border-yellow-500/20 p-3 rounded-lg text-sm"
                  >
                    {item}
                  </div>
                ))}
              </div>
            </div>
          )}

          {/* ACTIONS */}
          {insight.actions?.length > 0 && (
            <div>
              <h4 className="text-blue-400 mb-2">🚀 Actions</h4>
              <div className="space-y-2">
                {insight.actions.map((item, i) => (
                  <div
                    key={i}
                    className="bg-blue-500/10 border border-blue-500/20 p-3 rounded-lg text-sm"
                  >
                    {item}
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      ) : (
        <div className="bg-zinc-800 p-5 rounded-2xl text-center text-zinc-400">
          AI is analyzing your data...
        </div>
      )}

      {/* CHART */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* LINE */}
        <div className="lg:col-span-2 bg-zinc-800 p-4 rounded-2xl shadow">
          <h3 className="mb-3 text-lg font-semibold">Revenue Trend</h3>

          <ResponsiveContainer width="100%" height={250}>
            <LineChart data={data.charts?.area || []}>
              <XAxis dataKey="x" stroke="#aaa" />
              <YAxis stroke="#aaa" />
              <Tooltip />
              <Line
                type="monotone"
                dataKey="y"
                stroke="#6366f1"
                strokeWidth={3}
              />
            </LineChart>
          </ResponsiveContainer>
        </div>

        {/* PIE */}
        <div className="bg-zinc-800 p-4 rounded-2xl shadow">
          <h3 className="mb-3 text-lg font-semibold">Top Products</h3>

          <ResponsiveContainer width="100%" height={250}>
            <PieChart>
              <Pie
                data={data.charts?.pie || []}
                dataKey="value"
                nameKey="name"
                outerRadius={80}
              >
                {(data.charts?.pie || []).map((_, i) => (
                  <Cell key={i} fill={COLORS[i % COLORS.length]} />
                ))}
              </Pie>
              <Tooltip />
            </PieChart>
          </ResponsiveContainer>
        </div>
      </div>

      {/* TOP PRODUCTS */}
      <div className="bg-zinc-800 p-4 rounded-2xl shadow">
        <h3 className="mb-3 text-lg font-semibold">Top Selling</h3>

        {(data.charts?.bars || []).map((b, i) => (
          <div key={i} className="mb-3">
            <div className="flex justify-between text-sm">
              <span>{b.name}</span>
              <span>{formatMoney(b.total)}</span>
            </div>

            <div className="w-full bg-zinc-700 h-2 rounded mt-1">
              <div
                className="bg-indigo-500 h-2 rounded"
                style={{
                  width: `${
                    (b.total / data.charts?.bars?.[0]?.total) * 100 || 0
                  }%`,
                }}
              />
            </div>
          </div>
        ))}
      </div>

      {/* PRICING */}
      <div className="bg-zinc-800 p-4 rounded-2xl shadow">
        <h3 className="mb-3 text-lg font-semibold">💰 Pricing Suggestion</h3>

        <div className="grid grid-cols-2 gap-4">
          {(data.pricing || []).map((p, i) => (
            <div
              key={i}
              className="bg-zinc-700 p-3 rounded-lg flex justify-between hover:bg-zinc-600 transition"
            >
              <span>{p.name}</span>
              <span className="text-indigo-400 font-semibold">
                {p.suggestion}
              </span>
            </div>
          ))}
        </div>
      </div>

      {/* ALERT */}
      {data.alerts?.length > 0 && (
        <div className="bg-red-500/10 border border-red-500 p-4 rounded-xl">
          <h3 className="text-red-400 font-semibold mb-2">⚠️ Alerts</h3>
          {data.alerts.map((a, i) => (
            <p key={i} className="text-sm">
              {a}
            </p>
          ))}
        </div>
      )}
    </div>
  );
}
