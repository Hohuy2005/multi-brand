export default function StatCard({ label, value, delta }) {
  return (
    <div className="bg-zinc-900 border border-zinc-800 rounded-2xl p-5 shadow hover:shadow-lg transition">
      <p className="text-sm text-zinc-400">{label}</p>

      <h3 className="text-3xl font-bold mt-2 text-white">{value}</h3>

      <p
        className={`mt-2 text-sm ${
          delta?.startsWith("+") ? "text-emerald-400" : "text-red-400"
        }`}
      >
        {delta} tuần này
      </p>
    </div>
  );
}
