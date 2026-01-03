import React, { useState, useEffect } from "react";
import "bootstrap/dist/css/bootstrap.min.css";
import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import "./App.css";
import Home from "./Pages/Public/Home";
import About from "./Pages/Public/About";
import Contact from "./Pages/Public/Contact";
import Registration from "./Pages/Auth/Registration";
import Footer from "./Pages/Public/Footer";
import axios from "axios";
// transactionPage
import TransactionPage from "./Pages/Auth/TransactionPage";

// login page
import LoginModal from "./Pages/Auth/LoginModal";

// account-recovery page
import AccountRecovery from "./Pages/Auth/AccountRecovery";

// dashboards
import StaffDashboard from "./Pages/Staff/StaffDashboard";
import DonorDashboard from "./Pages/Donor/DonorDashboard";
import UploadDocs from "./Pages/Beneficiary/UploadDocs";
import BeneficiaryDashboard from "./Pages/Beneficiary/BeneficiaryDashboard";
import BeneficiaryDetails from "./Pages/Staff/BeneficiaryDetails";
import BeneficiaryHelpRequests from "./Pages/Staff/BeneficiaryHelpRequests";
import DonationHistory from "./Pages/Donor/DonationHistory";
import StaffAllocation from "./Pages/Staff/StaffAllocation";
import BeneficiaryHistory from "./Pages/Beneficiary/BeneficiaryHistory";

// navbars
import PublicNavbar from "./Pages/Public/PublicNavbar";
import DonorNavbar from "./Pages/Donor/DonorNavbar";
import BeneficiaryNavbar from "./Pages/Beneficiary/BeneficiaryNavbar";
import StaffNavbar from "./Pages/Staff/StaffNavbar";

// protected route
import ProtectedRoute from "./Pages/Auth/ProtectedRoute";

function App() {
  axios.defaults.withCredentials = true; // send cookies with all requests
  axios.defaults.baseURL = "http://127.0.0.1:8000/api/";

  const [showLogin, setShowLogin] = useState(false);

  // detecting role from localStorage
  const [role, setRole] = useState(
    (localStorage.getItem("role") || "").toLowerCase()
  );

  // check session with backend when app loads
  useEffect(() => {
    const checkSession = async () => {
      try {
        const res = await axios.get("check-session/"); // must exist in backend
        if (res.data.role) {
          setRole(res.data.role.toLowerCase());
          localStorage.setItem("role", res.data.role.toLowerCase());
        } else {
          setRole("");
          localStorage.removeItem("role");
        }
      } catch (err) {
        setRole("");
        localStorage.removeItem("role");
      }
    };

    checkSession();
  }, []);

  // sync role between tabs
  useEffect(() => {
    const handleStorageChange = () => {
      setRole((localStorage.getItem("role") || "").toLowerCase());
    };

    window.addEventListener("storage", handleStorageChange);
    return () => {
      window.removeEventListener("storage", handleStorageChange);
    };
  }, []);

  // decide navbar
  let NavbarComponent;
  if (role === "donor") {
    NavbarComponent = DonorNavbar;
  } else if (role === "staff") {
    NavbarComponent = StaffNavbar;
  } else if (role === "beneficiary") {
    NavbarComponent = BeneficiaryNavbar;
  } else {
    NavbarComponent = PublicNavbar;
  }

  return (
    <Router>
      {/* Navbar shown always */}
      <NavbarComponent setShowLogin={setShowLogin} setRole={setRole} />

      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/about" element={<About />} />
        <Route path="/contact" element={<Contact />} />
        <Route path="/registration" element={<Registration />} />

        <Route
  path="/staff-dashboard"
  element={
    <ProtectedRoute role={role} allowedRoles={["staff"]}>
      <StaffDashboard />
    </ProtectedRoute>
  }
/>

<Route
  path="/donor-dashboard"
  element={
    <ProtectedRoute role={role} allowedRoles={["donor"]}>
      <DonorDashboard />
    </ProtectedRoute>
  }
/>

<Route
  path="/beneficiary-dashboard"
  element={
    <ProtectedRoute role={role} allowedRoles={["beneficiary"]}>
      <BeneficiaryDashboard />
    </ProtectedRoute>
  }
/>


        {/* other pages */}
        <Route path="/upload-docs" element={<UploadDocs />} />
        <Route path="/beneficiary/:id" element={<BeneficiaryDetails />} />
        <Route path="/transaction" element={<TransactionPage />} />
        <Route path="/account-recovery" element={<AccountRecovery />} />
        <Route path="/beneficiary-help-request" element={< BeneficiaryHelpRequests/>} />
        <Route path="/donor/donation-history" element={<DonationHistory />} />
        <Route path="/staff-allocation" element={<StaffAllocation />} />
        <Route path="/beneficiary_history" element={<  BeneficiaryHistory/>} />
      </Routes>

      <Footer />

      <LoginModal
        show={showLogin}
        onHide={() => setShowLogin(false)}
        setRole={setRole}
      />
    </Router>
  );
}

export default App;
