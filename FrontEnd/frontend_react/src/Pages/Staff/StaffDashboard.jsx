import React, { useEffect, useState } from "react";
import api from "../Auth/axiosConfig";
import { Table, Button, Container, Spinner } from "react-bootstrap";
import { useNavigate, useLocation } from "react-router-dom";

export default function StaffDashboard() {
  const [allBeneficiaries, setAllBeneficiaries] = useState([]);
  const [approvedBeneficiaries, setApprovedBeneficiaries] = useState([]);
  const [donors, setDonors] = useState([]);
  const [staffName, setStaffName] = useState("");
  const [loading, setLoading] = useState(false);
  const navigate = useNavigate();
  const location = useLocation();

  useEffect(() => {
    const role = localStorage.getItem("role");
    const firstName = localStorage.getItem("first_name");
    if (role === "Staff") {
      setStaffName(firstName || "");
      fetchAllBeneficiaries();
      fetchApprovedBeneficiaries();
      fetchDonors();
    }
  }, [location]);

  const fetchAllBeneficiaries = async () => {
    try {
      setLoading(true);
      const res = await api.get("beneficiaries/list/", { withCredentials: true });
      setAllBeneficiaries(res.data);
    } catch (err) {
      console.error("Failed to fetch beneficiaries:", err);
      alert("Failed to fetch beneficiaries. Make sure you are logged in as staff.");
    } finally {
      setLoading(false);
    }
  };

  const fetchApprovedBeneficiaries = async () => {
    try {
      const res = await api.get("beneficiaries/approved/");
      setApprovedBeneficiaries(res.data);
    } catch (err) {
      console.error("Failed to fetch approved beneficiaries:", err);
    }
  };

  const fetchDonors = async () => {
    try {
      const res = await api.get("donors/");
      setDonors(res.data);
    } catch (err) {
      console.error("Failed to fetch donors:", err);
    }
  };

  const goToDetails = (id) => {
    navigate(`/beneficiary/${id}`);
  };

  return (
    <Container className="mt-4">
      <h2 className="mb-4">Welcome back {staffName}</h2>

      {/*  Table 1: Pending Beneficiaries */}
      <h4>Pending Requests</h4>
      {loading ? (
        <div className="text-center my-4">
          <Spinner animation="border" /> <p>Loading beneficiaries...</p>
        </div>
      ) : (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>ID</th>
              <th>Name</th>
              <th>Phone</th>
              <th>Help Category</th>
              <th>Status</th>
              <th>Registered At</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            {allBeneficiaries.length > 0 ? (
              allBeneficiaries.map((b) => (
                <tr key={b.beneficiary_id}>
                  <td>{b.beneficiary_id}</td>
                  <td>{b.name}</td>
                  <td>{b.phone}</td>
                  <td>{b.category_of_help}</td>
                  <td>{b.verification_status}</td>
                  <td>{new Date(b.created_at).toLocaleString()}</td>
                  <td>
                    <Button
                      variant="info"
                      size="sm"
                      onClick={() => goToDetails(b.beneficiary_id)}
                    >
                      Details
                    </Button>
                  </td>
                </tr>
              ))
            ) : (
              <tr>
                <td colSpan="7" className="text-center text-muted">
                  No beneficiaries found.
                </td>
              </tr>
            )}
          </tbody>
        </Table>
      )}

      {/*  Table 2: Approved Beneficiaries */}
      <h4 className="mt-5">Total Beneficiaries</h4>
      <Table striped bordered hover>
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Help Type</th>
            <th>Total Received (₹)</th>
          </tr>
        </thead>
        <tbody>
          {approvedBeneficiaries.length > 0 ? (
            approvedBeneficiaries.map((b) => (
              <tr key={b.beneficiary_id}>
                <td>{b.beneficiary_id}</td>
                <td>{b.name}</td>
                <td>{b.phone}</td>
                <td>{b.email}</td>
                <td>{b.help_type}</td>
                <td>{b.total_received || 0}</td> 
              </tr>
            ))
          ) : (
            <tr>
              <td colSpan="6" className="text-center text-muted">
                No approved beneficiaries found.
              </td>
            </tr>
          )}
        </tbody>
      </Table>

      {/* Table 3: Donors */}
      <h4 className="mt-5">Total Donors</h4>
      <Table striped bordered hover>
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Occupation</th>
            <th>Total Donated (₹)</th> 
          </tr>
        </thead>
        <tbody>
          {donors.length > 0 ? (
            donors.map((d) => (
              <tr key={d.donor_id}>
                <td>{d.donor_id}</td>
                <td>
                  {d.user?.first_name} {d.user?.last_name}
                </td>
                <td>{d.user?.phone}</td>
                <td>{d.user?.email}</td>
                <td>{d.occupation}</td>
                <td>{d.total_donated || 0}</td>
              </tr>
            ))
          ) : (
            <tr>
              <td colSpan="6" className="text-center text-muted">
                No donors found.
              </td>
            </tr>
          )}
        </tbody>
      </Table>
    </Container>
  );
}
