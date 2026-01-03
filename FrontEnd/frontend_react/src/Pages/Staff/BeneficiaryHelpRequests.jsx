// src/components/BeneficiaryHelpRequests.jsx
import React, { useEffect, useState } from "react";
import api from '../Auth/axiosConfig';
import { Table, Button, Container, Spinner, Modal } from "react-bootstrap";

export default function BeneficiaryHelpRequests() {
  const [requests, setRequests] = useState([]);
  const [loading, setLoading] = useState(true);
  const [showModal, setShowModal] = useState(false);
  const [currentDoc, setCurrentDoc] = useState(null);

  useEffect(() => {
    fetchHelpRequests();
  }, []);

  const fetchHelpRequests = async () => {
    setLoading(true);
    try {
      const res = await api.get("help-requests/staff/");
      setRequests(res.data);
    } catch (err) {
      console.error("Error fetching help requests:", err);
    } finally {
      setLoading(false);
    }
  };

  const handleVerify = async (requestId, status) => {
    try {
      const res = await api.patch(`help-requests/${requestId}/verify/`, { status });

      // this update local state instantly
      setRequests((prev) =>
        prev.map((req) =>
          req.request_id === requestId
            ? { ...req, status: res.data.status, verified_by_name: res.data.verified_by_name }
            : req
        ).filter((req) => !(status === "rejected" && req.request_id === requestId))
      );
    } catch (err) {
      console.error("Error verifying request:", err);
      alert("Failed to verify request. Check console for details.");
    }
  };

  const handleViewDocument = (docUrl) => {
    if (docUrl) {
      setCurrentDoc(docUrl);
      setShowModal(true);
    } else {
      alert("No document available");
    }
  };

  const handleCloseModal = () => {
    setShowModal(false);
    setCurrentDoc(null);
  };

  if (loading) {
    return (
      <Container className="text-center mt-5">
        <Spinner animation="border" />
      </Container>
    );
  }

  return (
    <Container className="mt-4">
      <h2 className="mb-4">Beneficiaries Help Requests</h2>
      <Table striped bordered hover responsive>
        <thead>
          <tr>
            <th>ID</th>
            <th>Beneficiary</th>
            <th>Category</th>
            <th>Description</th>
            <th>Amount</th>
            <th>Document</th>
            <th>Status</th>
            <th>Verified By</th>
            <th>Submitted</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {requests.length > 0 ? (
            requests.map((req) => (
              <tr key={req.request_id}>
                <td>{req.request_id}</td>
                <td>{req.beneficiary_name}</td>
                <td>{req.category_of_help}</td>
                <td>{req.description}</td>
                <td>₹{req.money_required}</td>
                <td>
                  {req.document_url ? (
                    <Button
                      variant="link"
                      onClick={() => handleViewDocument(req.document_url)}
                    >
                      View Document
                    </Button>
                  ) : (
                    "No document"
                  )}
                </td>
                <td>{req.status}</td>
                <td>{req.verified_by_name ? req.verified_by_name : "-"}</td>
                <td>{new Date(req.submitted_at).toLocaleString()}</td>
                <td>
                  {req.status === "pending" ? (
                    <>
                      <Button
                        variant="success"
                        size="sm"
                        className="me-2"
                        onClick={() => handleVerify(req.request_id, "approved")}
                      >
                        Approve
                      </Button>
                      <Button
                        variant="danger"
                        size="sm"
                        onClick={() => handleVerify(req.request_id, "rejected")}
                      >
                        Reject
                      </Button>
                    </>
                  ) : (
                    <span>Already {req.status}</span>
                  )}
                </td>
              </tr>
            ))
          ) : (
            <tr>
              <td colSpan="10" className="text-center">No requests found.</td>
            </tr>
          )}
        </tbody>
      </Table>

      {/* Document Modal */}
      <Modal show={showModal} onHide={handleCloseModal} size="lg" centered>
        <Modal.Header closeButton>
          <Modal.Title>Document Preview</Modal.Title>
        </Modal.Header>
        <Modal.Body className="text-center">
          {currentDoc ? (
            <>
              {currentDoc.endsWith(".pdf") ? (
                <iframe
                  src={currentDoc}
                  title="PDF Preview"
                  width="100%"
                  height="500px"
                  style={{ border: "none" }}
                />
              ) : currentDoc.match(/\.(jpg|jpeg|png|gif)$/i) ? (
                <img
                  src={currentDoc}
                  alt="Uploaded Document"
                  style={{ maxWidth: "100%", maxHeight: "500px" }}
                />
              ) : (
                <a href={currentDoc} target="_blank" rel="noopener noreferrer">
                  Download Document
                </a>
              )}
            </>
          ) : (
            <p>No document available</p>
          )}
        </Modal.Body>
      </Modal>
    </Container>
  );
}
