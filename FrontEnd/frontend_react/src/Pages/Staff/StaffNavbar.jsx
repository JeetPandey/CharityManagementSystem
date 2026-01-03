import React from "react";
import { Navbar, Nav, Container, Button } from "react-bootstrap";
import { Link, useNavigate } from "react-router-dom";
import api from "../Auth/axiosConfig";
import "../Styles/PublicNavbar.css"; //Shared navbar styles

export default function StaffNavbar({ setRole }) {
  const navigate = useNavigate();

  const handleLogout = async () => {
    try {
      await api.post("logout/", {}, { withCredentials: true });

      // Clear local storage
      localStorage.removeItem("username");
      localStorage.removeItem("role");

      // Update App.js state instantly (no refresh needed)
      if (setRole) setRole("");

      // Redirect to homepage
      navigate("/");
    } catch (error) {
      console.error("Logout failed", error);
    }
  };

  return (
    <Navbar expand="lg" className="shadow-sm custom-navbar">
      <Container>
        <Navbar.Brand as={Link} to="/" className="brand-left">
          Online Charity Management
        </Navbar.Brand>
        <Navbar.Toggle aria-controls="staff-navbar-nav" />
        <Navbar.Collapse id="staff-navbar-nav" className="justify-content-end">
          <Nav className="align-items-center">
            {/* Landing page for staff */}
            <Nav.Link as={Link} to="/staff-dashboard">Dashboard</Nav.Link>
            <Nav.Link as={Link} to="/beneficiary-help-request">Profile</Nav.Link>
            <Nav.Link as={Link} to='/staff-allocation'>Help</Nav.Link>

            {/* Logout button */}
            <Button className="ms-3 btn-logout " onClick={handleLogout}>
              Logout
            </Button>

            {/* Mobile logout link */}
            <Nav.Link
              className="d-lg-none"
              onClick={handleLogout}
            >
              Logout
            </Nav.Link>
          </Nav>
        </Navbar.Collapse>
      </Container>
    </Navbar>
  );
}
