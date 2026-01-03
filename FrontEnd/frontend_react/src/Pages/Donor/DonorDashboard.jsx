import React, { useEffect, useState } from "react";
import { Card, Button, Container, Table, Alert, Spinner } from "react-bootstrap";
import { useNavigate } from "react-router-dom";
import api from "../Auth/axiosConfig";

export default function DonorDashboard() {
  const navigate = useNavigate();
  const [beneficiaries, setBeneficiaries] = useState([]);
  const [donorName, setDonorName] = useState("");
  const [donorEmail, setDonorEmail] = useState("");
  const [donorPhone, setDonorPhone] = useState("");
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");

  // Fetch donor info + approved beneficiaries
  useEffect(() => {
    const fetchData = async () => {
      try {
        const user_id = localStorage.getItem("user_id");
														 
        if (!user_id) throw new Error("User not logged in");

        // Fetch donor info from backend
        const donorRes = await api.get("donor/current/");
        if (!donorRes.data || !donorRes.data.user_id) throw new Error("Donor info not found")
        const donorData = donorRes.data;
        setDonorName(`${donorData.first_name} ${donorData.last_name || ""}`);
        setDonorEmail(donorData.email || "-");
        setDonorPhone(donorData.phone || "-");

        // Fetch approved help requests (available beneficiaries)
        const res = await api.get("help_requests/approved/");
        setBeneficiaries(res.data);
        setLoading(false);
      } catch (err) {
        console.error(err);
        setError("Something went wrong while fetching data.");
        setLoading(false);
      }
    };
    fetchData();
  }, []);

  // Navigate to Transaction page for beneficiary donation
  const donateToBeneficiary = (beneficiary) => {
    navigate("/transaction", { state: { type: beneficiary.help_type, beneficiary } });
  };

  // Navigate to Transaction page for general donation
  const generalDonate = () => {
    navigate("/transaction", { state: { type: "General", beneficiary: null } });
  };

  if (loading) return <Spinner animation="border" className="d-block mx-auto mt-5" />;
  if (error) return <Alert variant="danger" className="mt-4">{error}</Alert>;

  return (
    <Container className="mt-4">
      <h2 className="text-center mb-4">Donor Dashboard</h2>

      {/* Profile */}
      <Card className="mb-4">
        <Card.Body>
          <h5>Welcome, {donorName}</h5>
          <p>Email: {donorEmail}</p>
          <p>Phone: {donorPhone}</p>
        </Card.Body>
      </Card>

      {/* Available Beneficiaries */}
      <h4 className="mt-4">Available Beneficiaries</h4>
      {beneficiaries.length === 0 ? (
        <Alert variant="info">No approved beneficiaries available at the moment.</Alert>
      ) : (
        <Table striped bordered hover>
          <thead>
            <tr>
              <th>Name</th>
              <th>Help Type</th>
              <th>Requirement</th>
              <th>Money Required (₹)</th>
              <th>Status</th>
              <th>Donate</th>
            </tr>
          </thead>
          <tbody>
            {beneficiaries.map((b) => (
              <tr key={b.request_id}>
                <td>{b.beneficiary_name}</td>
                <td>{b.help_type}</td>
                <td>{b.requirement}</td>
                <td>{b.money_required}</td>
                <td>{b.status}</td>
                <td>
                  <Button
                    variant="success"
                    onClick={() =>
                      donateToBeneficiary({
												 
                        beneficiary_id: b.beneficiary_id,
                        name: b.beneficiary_name,
                        helpType: b.help_type,
                        requirement: b.requirement,
														 
                        status: b.status,
                        money_required: b.money_required,
                      })
                    }
                  >
                    Donate
                  </Button>
                </td>
              </tr>
            ))}
          </tbody>
        </Table>
      )}

      {/* General Donation Box */}
      <Card className="mt-5 mb-4">
        <Card.Body>
          <h5>Make a General Donation</h5>
          <p>
            You can donate any amount towards general causes. Select donation type in the next page.
          </p>
          <Button variant="primary" onClick={generalDonate}>
            Donate
          </Button>
        </Card.Body>
      </Card>
    </Container>
  );
}
