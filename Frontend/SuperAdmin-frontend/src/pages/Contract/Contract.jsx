import React, { useEffect, useState } from "react";
import axios from "axios";
import {
  MagnifyingGlassIcon,
  EyeIcon,
  ShieldCheckIcon,
  ClipboardIcon,
} from "@heroicons/react/24/outline";
import { API } from "../../api/config";

export default function ContractManagement() {
  const [contracts, setContracts] = useState([]);
  const [search, setSearch] = useState("");
  const [loading, setLoading] = useState(true);
  const [verifyingId, setVerifyingId] = useState(null);

  const token = localStorage.getItem("token");

  const fetchContracts = async () => {
    if (!token) {
      setLoading(false);
      return;
    }

    try {
      const res = await axios.get(API.GET_CONTRACT, {
        headers: { Authorization: `Bearer ${token}` },
      });
      setContracts(res.data.contracts || []);
    } catch (err) {
      console.error("Lỗi lấy contracts:", err.response?.data || err.message);
      setContracts([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchContracts();
  }, []);

  const handleVerify = async (id) => {
    if (!token) return;

    setVerifyingId(id);
    try {
      const res = await axios.post(
        API.VERIFY_CONTRACT(id),
        {},
        { headers: { Authorization: `Bearer ${token}` } }
      );

      const { verification } = res.data;

      if (verification?.valid) {
        alert(" Hợp đồng hợp lệ (không bị sửa)");
      } else {
        alert(
          ` Hợp đồng KHÔNG hợp lệ\n\nLý do: ${
            verification?.reason || "Hash không khớp"
          }`
        );
      }

      fetchContracts();
    } catch (err) {
      console.error("Verify thất bại:", err.response?.data || err.message);
      alert(" Xác minh thất bại");
    } finally {
      setVerifyingId(null);
    }
  };

  const copyText = async (text) => {
    if (!text) return;
    try {
      await navigator.clipboard.writeText(text);
      alert("Đã copy");
    } catch (error) {
      console.error("Copy thất bại:", error);
    }
  };

  const shortenText = (text, start = 6, end = 4) => {
    if (!text) return "—";
    if (text.length <= start + end) return text;
    return `${text.slice(0, start)}...${text.slice(-end)}`;
  };

  const getStatusBadge = (status) => {
    switch (status) {
      case "ACTIVE":
        return (
          <span className="px-3 py-1 text-xs rounded-full bg-green-600">
            Đang hiệu lực
          </span>
        );
      case "PENDING":
        return (
          <span className="px-3 py-1 text-xs rounded-full bg-yellow-500 text-black">
            Chờ thanh toán
          </span>
        );
      case "CANCELLED":
        return (
          <span className="px-3 py-1 text-xs rounded-full bg-red-600">
            Đã hủy
          </span>
        );
      default:
        return (
          <span className="px-3 py-1 text-xs rounded-full bg-zinc-600">
            {status}
          </span>
        );
    }
  };
  const filteredContracts = contracts.filter(
    (c) =>
      c.title?.toLowerCase().includes(search.toLowerCase()) ||
      c.id?.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div className="p-6 min-h-screen bg-black text-white">
      <h1 className="text-2xl font-bold mb-6">Quản lý hợp đồng ký số</h1>

      <div className="flex items-center gap-2 mb-6 max-w-md">
        <MagnifyingGlassIcon className="h-5 w-5 text-gray-400" />
        <input
          type="text"
          placeholder="Tìm theo tiêu đề hoặc mã hợp đồng..."
          className="flex-1 px-3 py-2 rounded-lg border border-zinc-700 bg-zinc-800"
          value={search}
          onChange={(e) => setSearch(e.target.value)}
        />
      </div>

      <table className="min-w-full text-sm bg-zinc-900 rounded-lg overflow-hidden">
        <thead>
          <tr className="border-b border-zinc-700 text-left">
            <th className="py-3 px-4">Tiêu đề</th>
            <th className="py-3 px-4">Mã hợp đồng</th>
            <th className="py-3 px-4">Trạng thái</th>
            <th className="py-3 px-4">Hash nội dung</th>
            <th className="py-3 px-4">Tx Hash</th>
            <th className="py-3 px-4">Blockchain ID</th>
            <th className="py-3 px-4">Ngày tạo</th>
            <th className="py-3 px-4 text-center">Thao tác</th>
          </tr>
        </thead>

        <tbody>
          {loading && (
            <tr>
              <td colSpan={8} className="text-center py-6">
                Đang tải...
              </td>
            </tr>
          )}

          {!loading && filteredContracts.length === 0 && (
            <tr>
              <td colSpan={8} className="text-center py-6 text-gray-400">
                Không có dữ liệu
              </td>
            </tr>
          )}

          {!loading &&
            filteredContracts.map((c) => (
              <tr key={c.id} className="border-b border-zinc-800">
                <td className="py-3 px-4">{c.title || "—"}</td>
                <td className="py-3 px-4">{shortenText(c.id, 8, 6)}</td>
                <td className="py-3 px-4">{getStatusBadge(c.status)}</td>

                <td className="py-3 px-4">
                  {shortenText(c.content_hash, 8, 6)}
                </td>

                <td className="py-3 px-4">{shortenText(c.tx_hash, 8, 6)}</td>

                <td className="py-3 px-4">{c.blockchain_id ?? "—"}</td>

                <td className="py-3 px-4">
                  {c.created_at
                    ? new Date(c.created_at).toLocaleDateString("vi-VN")
                    : "—"}
                </td>

                <td className="py-3 px-4 flex justify-center gap-3">
                  <button
                    onClick={() =>
                      alert(
                        `Tiêu đề: ${c.title}\n\nNội dung: ${
                          c.content || "Không có"
                        }`
                      )
                    }
                  >
                    <EyeIcon className="h-5 w-5" />
                  </button>

                  <button
                    disabled={verifyingId === c.id}
                    onClick={() => handleVerify(c.id)}
                    className={`${
                      verifyingId === c.id
                        ? "opacity-50"
                        : "hover:text-green-300"
                    } text-green-400`}
                  >
                    <ShieldCheckIcon className="h-5 w-5" />
                  </button>
                </td>
              </tr>
            ))}
        </tbody>
      </table>
    </div>
  );
}
