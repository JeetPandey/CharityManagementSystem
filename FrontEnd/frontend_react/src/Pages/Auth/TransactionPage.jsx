import React, { useState, useEffect } from "react";
import { useLocation, useNavigate } from "react-router-dom";
import { Container, Card, Form, Button, Alert, Spinner } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function TransactionPage() {
  const location = useLocation();
  const navigate = useNavigate();

  const { type, beneficiary } = location.state || { type: "General", beneficiary: null };

  // For beneficiary-specific donation, amount is fixed
  const [amount, setAmount] = useState(beneficiary ? beneficiary.money_required : "");
  const [paymentMethod, setPaymentMethod] = useState("");
  const [dropdownSpecificID, setDropdownSpecificID] = useState("");
  const [donationType, setDonationType] = useState(type || "General");
  const [submitted, setSubmitted] = useState(false);
  const [error, setError] = useState("");
  const [loadingDonor, setLoadingDonor] = useState(true);
  const [donorId, setDonorId] = useState(null);

  // If coming from a beneficiary, hide dropdown and fix amount
  const isBeneficiarySelected = beneficiary !== null;
  const isGeneralDonation = donationType === "General" && !beneficiary;

  // Fetch donor_id for logged-in user
  useEffect(() => {
    const fetchDonor = async () => {
      try {
        const user_id = localStorage.getItem("user_id");
        if (!user_id) throw new Error("User not logged in");

        const donorRes = await api.get(`donors/?user__user_id=${user_id}`);
        if (!donorRes.data || donorRes.data.length === 0) throw new Error("Donor not found");

        setDonorId(donorRes.data[0].donor_id);
        setLoadingDonor(false);
      } catch (err) {
        console.error(err);
        setError("Unable to fetch donor info. Please login again.");
        setLoadingDonor(false);
      }
    };
    fetchDonor();
  }, []);

  useEffect(() => {
    setDonationType(type);
    if (beneficiary) setAmount(beneficiary.money_required);
  }, [type, beneficiary]);

  const handleSubmit = async (e) => {
    e.preventDefault();
  
    if (!amount || !paymentMethod || !dropdownSpecificID || !donorId) {
      setError("Please fill all required fields.");
      return;
    }
  
    setError("");
    setSubmitted(true);
  
    try {
      const payload = {
        transaction_amount: parseFloat(amount),  
        transaction_mode: paymentMethod,
        donor: donorId,
        user_id: localStorage.getItem("user_id"),  
        donor_ack_no: dropdownSpecificID,
        // Only include beneficiary if donation is beneficiary-specific
        ...(beneficiary && { beneficiary: beneficiary.beneficiary_id }),
      };
      console.log("Submitting donation payload:", payload);
  
      await api.post("transactions/", payload);
  
      alert("Donation successful!");
      navigate("/donor/donation-history");
    } catch (err) {
      console.error(err.response || err);
      if (err.response && err.response.data) {
        setError(err.response.data.error || JSON.stringify(err.response.data));
      } else {
        setError("Something went wrong. Please try again.");
      }
      setSubmitted(false);
    }
  };
  

  if (loadingDonor) return <Spinner animation="border" className="d-block mx-auto mt-5" />;

  return (
    <Container style={{ maxWidth: 600, marginTop: 40 }}>
      <h2 className="text-center mb-4">Donation Transaction</h2>

      <Card className="mb-4">
        <Card.Body>
          {beneficiary ? (
            <>
              <p><strong>Beneficiary Name:</strong> {beneficiary.name}</p>
              <p><strong>Help Type:</strong> {beneficiary.helpType}</p>
              <p><strong>Requirement:</strong> {beneficiary.requirement}</p>
              <p><strong>Status:</strong> {beneficiary.status}</p>
            </>
          ) : (
            <p><em>General donation (not tied to a specific beneficiary)</em></p>
          )}
        </Card.Body>
      </Card>

      {submitted && <Alert variant="success">Processing your donation...</Alert>}
      {error && <Alert variant="danger">{error}</Alert>}

      <Card>
        <Card.Body>
          <Form onSubmit={handleSubmit}>
            {/* Donation Type dropdown hidden for beneficiary or general donation */}
            {!isBeneficiarySelected && !isGeneralDonation && (
              <Form.Group className="mb-3" controlId="donationType">
                <Form.Label>Donation Type</Form.Label>
                <Form.Select
                  value={donationType}
                  onChange={(e) => setDonationType(e.target.value)}
                  required
                >
                  <option value="">Select Donation Type</option>
                  <option value="Education">Education</option>
                  <option value="Medical">Medical</option>
                  <option value="General">General Donation</option>
                </Form.Select>
              </Form.Group>
            )}

            {/* Donation Amount */}
            <Form.Group className="mb-3" controlId="amount">
              <Form.Label>Donation Amount (₹)</Form.Label>
              <Form.Control
                type="number"
                value={amount}
                onChange={(e) => setAmount(e.target.value)}
                placeholder="Enter amount"
                required
                disabled={isBeneficiarySelected} // fix for beneficiary
                min="1"
              />
            </Form.Group>

            {/* Payment Method */}
            <Form.Group className="mb-3" controlId="paymentMethod">
              <Form.Label>Payment Method</Form.Label>
              <Form.Select
                value={paymentMethod}
                onChange={(e) => setPaymentMethod(e.target.value)}
                required
              >
                <option value="">Select Payment Method</option>
                <option value="UPI">UPI</option>
                <option value="Credit Card">Credit Card</option>
                <option value="Debit Card">Debit Card</option>
                <option value="Net Banking">Net Banking</option>
              </Form.Select>
            </Form.Group>

            {/* Payment ID */}
            {paymentMethod && (
              <Form.Group className="mb-3" controlId="dropdownSpecificID">
                <Form.Label>{paymentMethod} ID / Reference</Form.Label>
                <Form.Control
                  type="text"
                  value={dropdownSpecificID}
                  onChange={(e) => setDropdownSpecificID(e.target.value)}
                  placeholder={`Enter ${paymentMethod} ID`}
                  required
                />
              </Form.Group>
            )}

            <div className="d-grid">
              <Button type="submit" variant="primary">
                Confirm Donation
              </Button>
            </div>
          </Form>
        </Card.Body>
      </Card>
    </Container>
  );
}
