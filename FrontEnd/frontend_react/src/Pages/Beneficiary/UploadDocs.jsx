import React, { useState } from "react";
import { Container, Form, Button, Card } from "react-bootstrap";
import { useNavigate } from "react-router-dom";   
import api from "../Auth/axiosConfig";

export default function UploadDocs() {
  const [formData, setFormData] = useState({
    docType: "",
    docNumber: "",
    file: null,
  });

  const [submitted, setSubmitted] = useState(false);
  const navigate = useNavigate();   

  const handleChange = (e) => {
    const { name, value, files } = e.target;
    setFormData({
      ...formData,
      [name]: files ? files[0] : value,
    });
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSubmitted(true);

    if (!formData.docType || !formData.docNumber || !formData.file) {
      alert("Please fill all fields and upload a document!");
      return;
    }

    try {
      const user_id = localStorage.getItem("user_id");
      if (!user_id) {
        alert("User not logged in!");
        return;
      }

      const uploadData = new FormData();
      uploadData.append("user_id", user_id);
      uploadData.append("document_type", formData.docType);
      uploadData.append("document_number", formData.docNumber);
      uploadData.append("document", formData.file);

      const res = await api.post("beneficiaries/upload-docs/", uploadData, {
        headers: { "Content-Type": "multipart/form-data" },
      });

      
      alert("Documents submitted successfully! Staff will verify them soon.");

      
      navigate("/");

      if (res.data.document_url) {
        console.log("Uploaded document available at:", res.data.document_url);
      }
    } catch (err) {
      console.error("Upload failed:", err.response?.data || err.message);
      alert("Failed to upload documents. Try again.");
    }
  };

  return (
    <Container style={{ padding: "40px", maxWidth: "600px" }}>
      <Card className="p-4 shadow-lg">
        <h2 className="text-center mb-4">Upload Documents</h2>
        <p className="text-muted text-center">
          Beneficiaries need to upload required documents for staff verification.
        </p>

        <Form onSubmit={handleSubmit}>
          <Form.Group className="mb-3" controlId="docType">
            <Form.Label>Document Type</Form.Label>
            <Form.Select
              name="docType"
              value={formData.docType}
              onChange={handleChange}
              isInvalid={submitted && !formData.docType}
            >
              <option value="">-- Select Document Type --</option>
              <option value="PAN">PAN Card</option>
              <option value="Aadhar">Aadhar Card</option>
            </Form.Select>
            <Form.Control.Feedback type="invalid">
              Please select a document type.
            </Form.Control.Feedback>
          </Form.Group>

          <Form.Group className="mb-3" controlId="docNumber">
            <Form.Label>Document Number</Form.Label>
            <Form.Control
              type="text"
              placeholder="Enter Document Number"
              name="docNumber"
              value={formData.docNumber}
              onChange={handleChange}
              isInvalid={submitted && !formData.docNumber}
            />
            <Form.Control.Feedback type="invalid">
              Please enter a valid document number.
            </Form.Control.Feedback>
          </Form.Group>

          <Form.Group className="mb-3" controlId="file">
            <Form.Label>Upload Document (Image/PDF)</Form.Label>
            <Form.Control
              type="file"
              accept=".jpg,.jpeg,.png,.pdf"
              name="file"
              onChange={handleChange}
              isInvalid={submitted && !formData.file}
            />
            <Form.Control.Feedback type="invalid">
              Please upload your document.
            </Form.Control.Feedback>
          </Form.Group>

          <div className="text-center">
            <Button variant="primary" type="submit">
              Submit for Verification
            </Button>
          </div>
        </Form>
      </Card>
    </Container>
  );
}
