import React, { useEffect, useState } from "react";
import api from "../Auth/axiosConfig";
import { Table, Button, Form, Alert } from "react-bootstrap";

export default function StaffAllocation() {
  const [beneficiaries, setBeneficiaries] = useState([]);
  const [loading, setLoading] = useState(true);
  const [totalGeneral, setTotalGeneral] = useState(0);

  //  Fetch numeric staff_id after login
  useEffect(() => {
    if (localStorage.getItem("role") === "Staff") {
      api
        .get("/staff/current/")
        .then((res) => {
          localStorage.setItem("staff_id", res.data.staff_id); // numeric staff ID
        })
        .catch((err) => console.error("Failed to fetch staff info", err));
    }
  }, []);

  //  Fetch beneficiaries + total general funds
  const fetchBeneficiaries = () => {
    setLoading(true);
    api
      .get("/staff/allocation-view/") //  correct endpoint
      .then((res) => {
        setBeneficiaries(res.data.beneficiaries || []);
        setTotalGeneral(res.data.total_general || 0);
        setLoading(false);
      })
      .catch((err) => {
        console.error("Error fetching beneficiaries:", err);
        setLoading(false);
      });
  };

  useEffect(() => {
    fetchBeneficiaries();
  }, []);

  const handleAllocate = (beneficiaryId, requiredAmount) => {
    if (!requiredAmount || requiredAmount <= 0) {
      alert("Invalid required amount");
      return;
    }

    api
      .post(`/staff/allocate-general/${beneficiaryId}/`, {
        amount: requiredAmount,
        staff_id: localStorage.getItem("staff_id"), //  numeric ID
      })
      .then((res) => {
        alert(res.data.success || "Amount allocated successfully!");
        fetchBeneficiaries(); // refresh list + total funds after allocation
      })
      .catch((err) => {
        console.error(err);
        alert(err.response?.data?.error || "Failed to allocate amount");
      });
  };

  if (loading) return <div>Loading beneficiaries...</div>;

  return (
    <div className="container mt-4">
      <h3>Allocate General Donations</h3>

      <Alert variant="info" className="fw-bold">
        💰 Total General Donation Available: ₹{totalGeneral}
      </Alert>

      {beneficiaries.length === 0 ? (
        <p>No beneficiaries with approved help requests.</p>
      ) : (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>Beneficiary ID</th>
              <th>Name</th>
              <th>Help Request</th>
              <th>Status</th>
              <th>Required Amount</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            {beneficiaries.map((b) => (
              <tr key={b.beneficiary_id}>
                <td>{b.beneficiary_id}</td>
                <td>{b.name}</td>
                <td>{b.help_request_description}</td>
                <td>{b.help_request_status}</td>
                <td>
                  <Form.Control
                    type="number"
                    value={b.money_required} 
                    readOnly 
                  />
                </td>
                <td>
                  <Button
                    size="sm"
                    onClick={() => handleAllocate(b.beneficiary_id, b.money_required)}
                  >
                    Allocate
                  </Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      )}
    </div>
  );
}
