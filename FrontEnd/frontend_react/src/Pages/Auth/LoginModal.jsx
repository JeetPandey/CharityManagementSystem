import React, { useState } from "react";
import { Modal, Button, Form } from "react-bootstrap";
import { Link, useNavigate } from "react-router-dom";
import api from './axiosConfig';

function LoginModal({ show, onHide,setRole }) {
  const [userId, setUserId] = useState("");
  const [password, setPassword] = useState("");
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const response = await api.post("login/", {
        user_id: userId,
        password: password,
      });

      if (response.status === 200) {
        const { user_id, role, verification_status, first_name } = response.data;

        // Store in localStorage
        localStorage.setItem("user_id", user_id);
        localStorage.setItem("role", role);
        localStorage.setItem("first_name", first_name); // For welcome message

        setRole(role.toLowerCase()); //navBar updates without refreshing

        // Redirect based on role
        if (role === "Donor") {
          alert("Login successful");
          navigate("/donor-dashboard");
        } else if (role === "Staff") {
          alert("Login successful");
          navigate("/staff-dashboard");
        } else if (role === "Beneficiary") {
          if (verification_status === "approved") {
            alert("Login successful");
            navigate("/beneficiary-dashboard");
          } else if (verification_status === "pending") {
            alert("Your account is awaiting staff approval.");
          } else if (verification_status === "rejected") {
            alert("Your account has been rejected by staff.");
          } else {
            alert("Please upload your documents for verification.");
            navigate("/upload-docs");
          }
        }

        onHide(); // close modal
      }
    } catch (error) {
      alert(
        error.response?.data?.error || "Login failed. Please try again."
      );
    }
  };

  return (
    <Modal show={show} onHide={onHide} centered>
      <Modal.Header closeButton>
        <Modal.Title>Login</Modal.Title>
      </Modal.Header>
      <Modal.Body>
        <Form onSubmit={handleSubmit}>
          <Form.Group controlId="formBasicUserId">
            <Form.Label>User ID</Form.Label>
            <Form.Control
              type="text"
              placeholder="Enter User ID"
              value={userId}
              onChange={(e) => setUserId(e.target.value)}
              required
            />
          </Form.Group>

          <Form.Group controlId="formBasicPassword" className="mt-3">
            <Form.Label>Password</Form.Label>
            <Form.Control
              type="password"
              placeholder="Enter Password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
          </Form.Group>

          <Button variant="primary" type="submit" className="mt-3 w-100">
            Login
          </Button>
          <Form.Text className="text-muted d-block mt-3">
            <Link to="/account-recovery?tab=userid" className="me-3">
              Forgot User ID?
            </Link>
            <Link to="/account-recovery?tab=password">Forgot Password?</Link>
          </Form.Text>
        </Form>
      </Modal.Body>
    </Modal>
  );
}

export default LoginModal;
