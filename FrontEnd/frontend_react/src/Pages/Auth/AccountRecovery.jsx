import React, { useState } from "react";
import { Container, Form, Button, Alert, Tabs, Tab } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function AccountRecovery() {
  const [activeTab, setActiveTab] = useState("userid");
  const [formData, setFormData] = useState({});
  const [message, setMessage] = useState("");
  const [error, setError] = useState("");

  const handleChange = (e) => {
    setFormData({ ...formData, [e.target.name]: e.target.value });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setMessage("");
    setError("");

    try {
      let url = "";
      if (activeTab === "userid") {
        url = "forgot-userid/"; 
      } else {
        url = "forgot-password/"; 
      }

      const res = await api.post(url, formData);

      if (res.data.message) {
        setMessage(res.data.message);
      } else {
        setError("Unexpected response from server.");
      }
    } catch (err) {
      console.error("Recovery failed:", err.response?.data || err.message);
      setError(err.response?.data?.error || "Something went wrong.");
    }
  };

  return (
    <Container className="mt-5" style={{ maxWidth: "500px" }}>
      <h3 className="text-center mb-4">Account Recovery</h3>

      <Tabs
        activeKey={activeTab}
        onSelect={(k) => {
          setActiveTab(k);
          setMessage("");
          setError("");
          setFormData({});
        }}
        className="mb-3"
      >
        {/* Recover User ID Tab */}
        <Tab eventKey="userid" title="Recover User ID">
          <Form onSubmit={handleSubmit}>
            <Form.Group className="mb-3">
              <Form.Label>First Name</Form.Label>
              <Form.Control
                type="text"
                name="name"
                placeholder="Enter your first name"
                value={formData.name || ""}
                onChange={handleChange}
                required
              />
            </Form.Group>
            <Form.Group className="mb-3">
              <Form.Label>Phone Number</Form.Label>
              <Form.Control
                type="text"
                name="phone"
                placeholder="Enter your phone number"
                value={formData.phone || ""}
                onChange={handleChange}
                required
              />
            </Form.Group>
            <Button type="submit" className="w-100">
              Get User ID
            </Button>
          </Form>
        </Tab>

        {/* Reset Password Tab */}
        <Tab eventKey="password" title="Reset Password">
          <Form onSubmit={handleSubmit}>
            <Form.Group className="mb-3">
              <Form.Label>User ID</Form.Label>
              <Form.Control
                type="text"
                name="user_id"
                placeholder="Enter your User ID"
                value={formData.user_id || ""}
                onChange={handleChange}
                required
              />
            </Form.Group>
            <Form.Group className="mb-3">
              <Form.Label>Phone Number</Form.Label>
              <Form.Control
                type="text"
                name="phone"
                placeholder="Enter your phone number"
                value={formData.phone || ""}
                onChange={handleChange}
                required
              />
            </Form.Group>
            <Form.Group className="mb-3">
              <Form.Label>New Password</Form.Label>
              <Form.Control
                type="password"
                name="new_password"
                placeholder="Enter new password"
                value={formData.new_password || ""}
                onChange={handleChange}
                required
              />
            </Form.Group>
            <Button type="submit" className="w-100">
              Reset Password
            </Button>
          </Form>
        </Tab>
      </Tabs>

      {/* messages */}
      {message && <Alert variant="success" className="mt-3">{message}</Alert>}
      {error && <Alert variant="danger" className="mt-3">{error}</Alert>}
    </Container>
  );
}
