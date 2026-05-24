import { useEffect, useMemo, useState } from "react";
import axios from "axios";
import StatCard from "../../components/StatCard";
import AreaChart from "../../components/AreaChart";
import BarChart from "../../components/BarChart";
import { API } from "../../api/config";

export default function Dashboard() {
  const [summary, setSummary] = useState(null);
  const [customers, setCustomers] = useState([]);
  const [forecast, setForecast] = useState({
    historical: [],
    forecast: [],
  });
  const [loading, setLoading] = useState(true);

  // =========================
  // FETCH DATA
  // =========================
  useEffect(() => {
    const fetchAIData = async () => {
      try {
        setLoading(true);

        const [summaryRes, customersRes, forecastRes] = await Promise.all([
          axios.get(API.AI_SUMMARY),
          axios.get(API.AI_CUSTOMERS),
          axios.get(API.AI_FORECAST),
        ]);

        setSummary(summaryRes.data || {});
        setCustomers(customersRes.data?.customer_segments || []);
        setForecast(
          forecastRes.data || {
            historical: [],
            forecast: [],
          }
        );
      } catch (error) {
        console.error("AI Dashboard load error:", error);
      } finally {
        setLoading(false);
      }
    };

    fetchAIData();
  }, []);

  // =========================
  // HELPERS
  // =========================
  const formatCurrency = (v) => `${Number(v || 0).toLocaleString("vi-VN")} đ`;

  // =========================
  // STATS
  // =========================
  const stats = useMemo(() => {
    const data = summary?.package_metrics || [];

    const totalRevenue = data.reduce(
      (s, p) => s + Number(p.total_revenue || 0),
      0
    );

    const totalOrders = data.reduce(
      (s, p) => s + Number(p.total_orders || 0),
      0
    );

    const totalBuyers = data.reduce(
      (s, p) => s + Number(p.unique_buyers || 0),
      0
    );

    const top =
      data.length > 0
        ? [...data].sort(
            (a, b) => Number(b.total_revenue) - Number(a.total_revenue)
          )[0]
        : null;

    return [
      {
        label: "Revenue",
        value: formatCurrency(totalRevenue),
        icon: "💰",
        accent: "emerald",
        delta: "+AI",
      },
      {
        label: "Orders",
        value: totalOrders,
        icon: "📦",
        accent: "blue",
        delta: "+AI",
      },
      {
        label: "Customers",
        value: totalBuyers,
        icon: "👥",
        accent: "violet",
        delta: "+AI",
      },
      {
        label: "Top Package",
        value: top?.name || "N/A",
        icon: "🚀",
        accent: "orange",
        delta: "+Best",
      },
    ];
  }, [summary]);

  // =========================
  // CHART DATA
  // =========================
  const areaData = useMemo(() => {
    return (summary?.package_metrics || []).map((i) => ({
      name: i.name,
      revenue: Number(i.total_revenue),
      orders: Number(i.total_orders),
    }));
  }, [summary]);

  const bars = useMemo(() => {
    return (summary?.package_metrics || []).map((i) => ({
      label: i.name,
      value: Number(i.unique_buyers),
    }));
  }, [summary]);

  const forecastData = useMemo(() => {
    return [
      ...(forecast?.historical || []).map((i) => ({
        name: i.month,
        revenue: i.revenue,
      })),
      ...(forecast?.forecast || []).map((i) => ({
        name: i.month,
        revenue: i.revenue,
      })),
    ];
  }, [forecast]);

  const nextRevenue = forecast?.forecast?.[0]?.revenue || 0;

  // =========================
  // UI
  // =========================
  return (
    <div className="space-y-6 text-white">
      {/* HEADER */}
      <section className="p-6 rounded-xl bg-white/5">
        <h1 className="text-2xl font-bold">AI Business Dashboard</h1>
        <p className="text-slate-400">{loading ? "Loading..." : "Live Data"}</p>
      </section>

      {/* STATS */}
      <section className="grid grid-cols-2 md:grid-cols-4 gap-4">
        {stats.map((s) => (
          <StatCard key={s.label} {...s} />
        ))}
      </section>

      {/* FORECAST QUICK */}
      <section className="p-5 rounded-xl bg-white/5">
        <p className="text-sm text-slate-400">Next Revenue</p>
        <h2 className="text-2xl text-emerald-300">
          {formatCurrency(nextRevenue)}
        </h2>
      </section>

      {/* 🔥 CHART SAME ROW */}
      <section className="grid grid-cols-1 lg:grid-cols-2 gap-4">
        <div className="p-5 rounded-xl bg-white/5">
          <div className="flex justify-between mb-3">
            <h2 className="font-semibold">Doanh thu</h2>
            <span className="text-slate-400 text-sm">VNĐ</span>
          </div>
          <AreaChart data={areaData} />
        </div>

        <div className="p-5 rounded-xl bg-white/5">
          <div className="flex justify-between mb-3">
            <h2 className="font-semibold">Nguồn đơn hàng</h2>
            <span className="text-slate-400 text-sm">%</span>
          </div>
          <BarChart items={bars} />
        </div>
      </section>

      {/* FORECAST CHART */}
      <section className="p-5 rounded-xl bg-white/5">
        <h2 className="mb-3 font-semibold">Dự báo doanh thu</h2>
        <AreaChart data={forecastData} />
      </section>

      {/* AI INSIGHTS */}
      <section className="p-5 rounded-xl bg-white/5">
        <h2 className="mb-3 font-semibold">AI Insights</h2>

        {(summary?.insights || []).map((i, idx) => (
          <p key={idx}>• {i}</p>
        ))}

        <div className="mt-4 text-cyan-300 whitespace-pre-line">
          {summary?.ai_summary}
        </div>
      </section>

      {/* SEGMENTS */}
      <section className="p-5 rounded-xl bg-white/5">
        <h2 className="mb-3 font-semibold">Customer Segments</h2>

        {customers.map((s, i) => (
          <div key={i}>
            {s.segment_name} - {s.users}
          </div>
        ))}
      </section>
    </div>
  );
}
