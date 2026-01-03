import React from "react";
import { Container, Row, Col } from "react-bootstrap";
import { Facebook, Twitter, Instagram, Linkedin } from "lucide-react"; //import icons


export default function Footer() {
  return (
    <footer className="footer  mt-5 pt-5 pb-4">
      <Container>
        <Row className="mb-4">
          {/* Column 1: Trust Info */}
          <Col md={4} className="mb-3 text-center text-md-start">
            <h4 className="text-dark">Online Charity Management </h4>
            <p>
              We are dedicated to making the world a better place through
              education, healthcare, and social support programs. Together, we
              can create lasting impact.
            </p>
          </Col>

          {/* Column 2: Quick Links */}
          <Col md={4} className="mb-3 text-center text-md-start">
            <h5>Quick Links</h5>
            <ul className="list-unstyled">
              <li>
                <a href="/" className="text-dark text-decoration-none">
                  Home
                </a>
              </li>
              <li>
                <a href="/about" className="text-dark text-decoration-none">
                  About Us
                </a>
              </li>
              
              <li>
                <a href="/contact" className="text-dark text-decoration-none">
                  Contact
                </a>
              </li>
              <li>
                <a href="/registration" className="text-dark text-decoration-none">
                  Donate
                </a>
              </li>
            </ul>
          </Col>

          {/* Column 3: Contact Info */}
          <Col md={4} className="mb-3 text-center text-md-start">
            <h5>Contact Us</h5>
            <p>📍 110081 Jain Nagar Karala, New Delhi, India</p>
            <p>📞 +91 87773 57996</p>
            <p>✉️ support@charityManagement.org</p>
            <div className="d-flex justify-content-center justify-content-md-start gap-3 mt-3">
              <a href="#" className="text-dark"><Facebook /></a>
              <a href="#" className="text-dark"><Twitter /></a>
              <a href="#" className="text-dark"><Instagram /></a>
              <a href="#" className="text-dark"><Linkedin /></a>
            </div>
          </Col>
        </Row>

        <hr className="border-dark" />

        {/* Bottom Section */}
        <Row>
          <Col className="text-center">
            <p className="mb-0">
              © {new Date().getFullYear()} Online Charity Management System. All Rights Reserved.
            </p>
          </Col>
        </Row>
      </Container>
    </footer>
  );
}
