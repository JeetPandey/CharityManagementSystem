import React from "react";
import { Navbar, Nav, Container, Button } from "react-bootstrap";
import { Link } from "react-router-dom";
import "../Styles/PublicNavbar.css";

export default function PublicNavbar({ setShowLogin }) {
  return (
    <Navbar bg="light" expand="lg" className="shadow-sm custom-navbar">
      <Container>
        {/* Brand */}
        <Navbar.Brand as={Link} to="/" className="brand-left">
          Online Charity Management
        </Navbar.Brand>

        <Navbar.Toggle aria-controls="basic-navbar-nav" />

        <Navbar.Collapse id="basic-navbar-nav" className="justify-content-end">
          <Nav className="align-items-center">
            <Nav.Link as={Link} to="/">Home</Nav.Link>
            <Nav.Link as={Link} to="/about">About Us</Nav.Link>
            <Nav.Link as={Link} to="/contact">Contact Us</Nav.Link>
            <Nav.Link as={Link} to="/registration">Registration</Nav.Link>

            {/* Login */}
            <Button
              className="btn-login ms-3 d-none d-lg-inline-block"
              onClick={() => setShowLogin(true)}
            >
              Login
            </Button>

            {/* Mobile login link */}
            <Nav.Link
              className="d-lg-none"
              onClick={() => setShowLogin(true)}
            >
              Login
            </Nav.Link>
          </Nav>
        </Navbar.Collapse>
      </Container>
    </Navbar>
  );
}
