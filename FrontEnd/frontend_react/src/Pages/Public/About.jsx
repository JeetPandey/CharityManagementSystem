import React from "react";
import { Container, Row, Col, Card } from "react-bootstrap";
import { FaUsers, FaHandHoldingHeart, FaCheckCircle, FaLock } from "react-icons/fa";

export default function About() {
  return (
    <Container style={{ padding: "40px" }}>
      <h1 className="text-center mb-4">About Us</h1>
      <p className="text-center mb-5">
        <strong>Charitable Trust</strong> is a non-profit digital platform
        designed to connect <strong>Donors</strong>, <strong>Beneficiaries</strong>,
        and <strong>Staff</strong> in a transparent and impactful way.  
        Our mission is to support <em>Medical</em> and <em>Educational</em> causes,
        ensuring that every contribution reaches the right hands.
      </p>

      {/* Mission */}
      <Row className="mb-4">
        <Col md={12}>
          <Card className="shadow-sm border-0">
            <Card.Body>
              <h3>Our Mission</h3>
              <p>
                To create a trusted online space where individuals and
                organizations can come together to support{" "}
                <strong>Medical</strong> and <strong>Educational</strong> needs.
                We believe in transparent giving, verified beneficiaries, and
                making a lasting difference in society.
              </p>
            </Card.Body>
          </Card>
        </Col>
      </Row>

      
      <h3 className="mb-3">How It Works</h3>
      <Row className="mb-4">
        <Col md={4}>
          <Card className="h-100 text-center shadow-sm border-0">
            <Card.Body>
              <FaHandHoldingHeart size={40} className="mb-3 text-primary" />
              <h5>Donors</h5>
              <p>
                Register, explore verified beneficiaries, and donate securely
                towards Medical or Educational causes.
              </p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={4}>
          <Card className="h-100 text-center shadow-sm border-0">
            <Card.Body>
              <FaUsers size={40} className="mb-3 text-success" />
              <h5>Beneficiaries</h5>
              <p>
                Register with valid documents (Aadhar/PAN). After staff
                verification, access the help you need.
              </p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={4}>
          <Card className="h-100 text-center shadow-sm border-0">
            <Card.Body>
              <FaCheckCircle size={40} className="mb-3 text-warning" />
              <h5>Staff</h5>
              <p>
                Review beneficiary documents, approve/reject applications, and
                ensure fair and transparent operations.
              </p>
            </Card.Body>
          </Card>
        </Col>
      </Row>

      
      <h3 className="mb-3">Why Choose Us?</h3>
      <Row>
        <Col md={6}>
          <Card className="mb-3 shadow-sm border-0">
            <Card.Body>
              <FaLock size={30} className="me-2 text-danger" />
              <strong>Secure Transactions</strong>
              <p className="mt-2 mb-0">
                All donations are processed safely and directly benefit the chosen cause.
              </p>
            </Card.Body>
          </Card>
        </Col>
        <Col md={6}>
          <Card className="mb-3 shadow-sm border-0">
            <Card.Body>
              <FaCheckCircle size={30} className="me-2 text-success" />
              <strong>Verified Beneficiaries</strong>
              <p className="mt-2 mb-0">
                Every beneficiary is verified by staff before receiving donations.
              </p>
            </Card.Body>
          </Card>
        </Col>
      </Row>

     
      <Row className="mt-4">
        <Col>
          <Card className="shadow-sm border-0">
            <Card.Body>
              <h3>Our Vision</h3>
              <p>
                To become a leading charitable platform where technology and
                compassion unite. We aim to ensure that every contribution
                brings hope, dignity, and opportunities for a brighter future.
              </p>
              <p>
                Together, we can build a stronger community — one donation, one
                verified beneficiary, and one positive change at a time.
              </p>
            </Card.Body>
          </Card>
        </Col>
      </Row>
    </Container>
  );
}
