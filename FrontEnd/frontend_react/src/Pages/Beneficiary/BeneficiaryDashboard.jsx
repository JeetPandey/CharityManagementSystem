import React, { useEffect, useState } from "react";
import { Container, Card, Form, Button } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function BeneficiaryDashboard() {
  const [userData, setUserData] = useState(null);
  const [helpType, setHelpType] = useState("education");
  const [description, setDescription] = useState("");
  const [requiredAmount, setRequiredAmount] = useState("");
  const [documentFile, setDocumentFile] = useState(null);
  const [message, setMessage] = useState("");

  useEffect(() => {
    const userId = localStorage.getItem("user_id");
    if (userId) {
      // Fetching beneficiary profile
      api
        .get(`beneficiary_profile/${userId}/`)
        .then((res) => setUserData(res.data))
        .catch((err) => console.error("Error fetching profile:", err));
    }
  }, []);

  if (!userData) return <p>Loading...</p>;

  const handleSubmit = async (e) => {
    e.preventDefault();

    if (!documentFile) {
      setMessage("Please upload a supporting document.");
      return;
    }

    const formData = new FormData();
    formData.append("user_id", userData.user_id); // backend expects user_id
    formData.append("category_of_help", helpType);
    formData.append("description", description);
    formData.append("money_required", requiredAmount);
    formData.append("document", documentFile); // backend expects "document"

    try {
      const res = await api.post("/help-request/", formData, {
        headers: { "Content-Type": "multipart/form-data" },
      });
      setMessage("Help request submitted successfully!");

      // reset form
      setDescription("");
      setRequiredAmount("");
      setDocumentFile(null);
    } catch (err) {
      console.error(err);
      if (err.response && err.response.data && err.response.data.error) {
        setMessage(err.response.data.error); // show backend error
      } else {
        setMessage("Error submitting help request.");
      }
    }
  };

  return (
    <Container className="mt-4">
      {/* Profile Card */}
      <Card className="p-3 mb-4">
        <h3>Welcome, {userData.name}</h3>
        <p>Phone: {userData.phone}</p>
        <p>Current Help Category: {userData.category_of_help}</p>
        <p>Status: {userData.verification_status}</p>
      </Card>

      {/* Help Request Form */}
      <Card className="p-3">
        <h4>Request New Help</h4>
        <Form onSubmit={handleSubmit}>
          <Form.Group className="mb-3">
            <Form.Label>Type of Help</Form.Label>
            <Form.Select
              value={helpType}
              onChange={(e) => setHelpType(e.target.value)}
            >
              <option value="education">Education</option>
              <option value="medical">Medical</option>
            </Form.Select>
          </Form.Group>

          <Form.Group className="mb-3">
            <Form.Label>Description of Requirement</Form.Label>
            <Form.Control
              as="textarea"
              rows={3}
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              required
            />
          </Form.Group>

          <Form.Group className="mb-3">
            <Form.Label>Money Required (₹)</Form.Label>
            <Form.Control
              type="number"
              value={requiredAmount}
              onChange={(e) => setRequiredAmount(e.target.value)}
              required
            />
          </Form.Group>

          <Form.Group className="mb-3">
            <Form.Label>Supporting Document</Form.Label>
            <Form.Control
              type="file"
              onChange={(e) => setDocumentFile(e.target.files[0])}
              required
            />
          </Form.Group>

          <Button type="submit">Submit Request</Button>
        </Form>
        {message && <p className="mt-2">{message}</p>}
      </Card>
    </Container>
  );
}
