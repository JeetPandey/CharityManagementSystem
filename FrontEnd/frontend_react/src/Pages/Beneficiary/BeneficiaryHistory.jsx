import React, { useEffect, useState } from "react";
import { Container, Table, Card } from "react-bootstrap";
import api from "../Auth/axiosConfig";

export default function BeneficiaryHistory() {
  const [transactions, setTransactions] = useState([]);
  const userId = localStorage.getItem("user_id");

  useEffect(() => {
    if (userId) {
      api.get(`transactions/beneficiary/${userId}/`)
        .then(res => setTransactions(res.data))
        .catch(err => console.error(err));
    }
  }, [userId]);

  return (
    <Container className="mt-4">
      <Card className="p-3">
        <h4>Help Received</h4>
        {transactions.length === 0 ? (
          <p>No transactions found.</p>
        ) : (
          <Table striped bordered hover responsive>
            <thead>
              <tr>
                <th>Date</th>
                <th>Type of Help</th>
                <th>Amount</th>
                <th>Mode</th>
                <th>Status</th> {/* 🔹 Changed column name */}
              </tr>
            </thead>
            <tbody>
              {transactions.map(txn => (
                <tr key={txn.transaction_id}>
                  <td>{new Date(txn.transaction_at).toLocaleDateString()}</td>
                  <td>{txn.donation_category || "-"}</td>
                  <td>₹{parseFloat(txn.transaction_amount).toFixed(2)}</td>
                  <td>{txn.transaction_mode || "-"}</td>
                  <td>Fulfilled</td> {/* 🔹 Always show fulfilled */}
                </tr>
              ))}
            </tbody>
          </Table>
        )}
      </Card>
    </Container>
  );
}
