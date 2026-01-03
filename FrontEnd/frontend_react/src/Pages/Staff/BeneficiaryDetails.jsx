import React, { useEffect, useState } from "react";
import { useParams, useNavigate } from "react-router-dom";
import { Container, Card, Button, Form, Modal } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function BeneficiaryDetails() {
  const { id } = useParams(); // get :id from URL
  const navigate = useNavigate();
  const [beneficiary, setBeneficiary] = useState(null);
  const [loading, setLoading] = useState(true);
  const [status, setStatus] = useState("");
  const [showDoc, setShowDoc] = useState(false); // modal toggle

  useEffect(() => {
    fetchBeneficiary();
  }, [id]);

  const fetchBeneficiary = async () => {
    try {
      const res = await api.get(`beneficiaries/${id}/`, { withCredentials: true });
      setBeneficiary(res.data);
      setStatus(res.data.verification_status);
      setLoading(false);
    } catch (err) {
      console.error("Error fetching beneficiary:", err);
      alert("Could not load beneficiary details.");
      setLoading(false);
    }
  };

  const updateStatus = async () => {
    try {
      await api.patch(
        `beneficiaries/${id}/update/`,
        { verification_status: status },
        { withCredentials: true }
      );
      alert("Verification status updated!");
      navigate("/staff-dashboard"); // go back after update
    } catch (err) {
      console.error("Error updating status:", err);
      alert("Failed to update status.");
    }
  };

  if (loading) return <p>Loading beneficiary details...</p>;

  if (!beneficiary) return <p>No beneficiary found.</p>;

  return (
    <Container className="mt-4">
      <Card>
        <Card.Body>
          <Card.Title>Beneficiary Request Details</Card.Title>
          <Card.Text>
            <strong>Name:</strong> {beneficiary.name} <br />
            <strong>Username:</strong> {beneficiary.username} <br />
            <strong>Phone:</strong> {beneficiary.phone} <br />
            <strong>Email:</strong> {beneficiary.email} <br />
            <strong>State:</strong> {beneficiary.state} <br />
            <strong>City:</strong> {beneficiary.city} <br />
            <strong>Area:</strong> {beneficiary.area} <br />
            <strong>PIN:</strong> {beneficiary.pin_number} <br />
            <strong>Street:</strong> {beneficiary.street} <br />
            <strong>Category of Help:</strong> {beneficiary.category_of_help} <br />
            <strong>Valid ID Type:</strong> {beneficiary.valid_id || "Not Provided"} <br />
            <strong>Status:</strong> {beneficiary.verification_status} <br />
          </Card.Text>

          {/*  View Document Button */}
          {beneficiary.document_url ? (
            <Button variant="primary" className="mb-3" onClick={() => setShowDoc(true)}>
              View Uploaded Document
            </Button>
          ) : (
            <p className="text-muted">No document uploaded</p>
          )}

          {/*  Verification update */}
          <Form.Group className="mb-3">
            <Form.Label>Update Verification Status</Form.Label>
            <Form.Select value={status} onChange={(e) => setStatus(e.target.value)}>
              <option value="pending">Pending</option>
              <option value="approved">Approved</option>
              <option value="rejected">Rejected</option>
            </Form.Select>
          </Form.Group>

          <Button variant="success" onClick={updateStatus}>
            Save Status
          </Button>
          <Button variant="secondary" className="ms-2" onClick={() => navigate("/staff-dashboard")}>
            Back
          </Button>
        </Card.Body>
      </Card>

      {/*  Modal for Document Preview */}
      <Modal show={showDoc} onHide={() => setShowDoc(false)} size="lg" centered>
        <Modal.Header closeButton>
          <Modal.Title>Uploaded Document</Modal.Title>
        </Modal.Header>
        <Modal.Body style={{ textAlign: "center" }}>
          {beneficiary.document_url?.endsWith(".pdf") ? (
            <iframe
              src={beneficiary.document_url}
              width="100%"
              height="500px"
              title="PDF Document"
            />
          ) : (
            <img
              src={beneficiary.document_url}
              alt="Uploaded Document"
              style={{ maxWidth: "100%", maxHeight: "500px" }}
            />
          )}
        </Modal.Body>
        <Modal.Footer>
          <Button variant="secondary" onClick={() => setShowDoc(false)}>
            Close
          </Button>
        </Modal.Footer>
      </Modal>
    </Container>
  );
}
