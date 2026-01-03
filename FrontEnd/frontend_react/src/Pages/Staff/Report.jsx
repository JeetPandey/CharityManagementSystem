import React, { useEffect, useState } from "react";
import { Container, Table, Card, Spinner } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function Report() {
  const [reports, setReports] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    api.get("reports/")
      .then((res) => {
        setReports(res.data);
      })
      .catch((err) => console.error("Failed to fetch reports:", err))
      .finally(() => setLoading(false));
  }, []);

  if (loading) {
    return (
      <div className="text-center mt-5">
        <Spinner animation="border" /> Loading reports...
      </div>
    );
  }

  return (
    <Container className="mt-4">
      <Card className="p-3 shadow-lg">
        <h4 className="text-center mb-3">Reports Summary</h4>

        {reports.length === 0 ? (
          <p className="text-center">No reports available.</p>
        ) : (
          <Table striped bordered hover responsive>
            <thead>
              <tr>
                <th>Report ID</th>
                <th>Category</th>
                <th>Transaction ID</th>
                <th>Beneficiary</th>
                <th>Amount</th>
                <th>Handled By</th>
                <th>Date</th>
              </tr>
            </thead>
            <tbody>
              {reports.map((r) => (
                <tr key={r.report_id}>
                  <td>{r.report_id}</td>
                  <td>{r.report_category}</td>
                  <td>{r.transaction_id}</td>
                  <td>{r.beneficiary_name || "-"}</td>
                  <td>₹{parseFloat(r.transaction_amount).toFixed(2)}</td>
                  <td>{r.staff_name}</td>
                  <td>{new Date(r.created_at).toLocaleString()}</td>
                </tr>
              ))}
            </tbody>
          </Table>
        )}
      </Card>
    </Container>
  );
}
