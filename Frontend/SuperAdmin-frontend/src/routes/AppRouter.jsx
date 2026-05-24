import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import Login from "../pages/Login";
import Dashboard from "../pages/Dashboard";
import Owner from "../pages/Owner";
import Package from "../pages/Package";
import AdminLayout from "../layout/AdminLayout";
import Contract from "../pages/Contract";

function AppRouter() {
  return (
    <Router>
      <Routes>
        <Route path="/" element={<Login />} />

        <Route path="/dashboard" element={<AdminLayout />}>
          <Route index element={<Dashboard />} />
          <Route path="Owner" element={<Owner />} />
          <Route path="Package" element={<Package />} />
          <Route path="Contract" element={<Contract />} />
        </Route>
      </Routes>
    </Router>
  );
}

export default AppRouter;
