import React, { useEffect, useState } from "react";
import api from "../Auth/axiosConfig";
import { Table, Button, Collapse } from "react-bootstrap";

export default function DonationHistory() {
  const [transactions, setTransactions] = useState([]);
  const [loading, setLoading] = useState(true);
  const [totalDonated, setTotalDonated] = useState(0);
  const [amountUsed, setAmountUsed] = useState(0);
  const [generalDonations, setGeneralDonations] = useState(0);
  const [lastDonationDate, setLastDonationDate] = useState("--");
  const [expandedRow, setExpandedRow] = useState(null);

  const fetchDonationHistory = () => {
    setLoading(true);
    const user_id = localStorage.getItem("user_id");
    if (!user_id) {
      console.error("User not logged in");
      setLoading(false);
      return;
    }

    api
      .get(`/donor/current/history/?user_id=${user_id}`)
      .then((res) => {
        const data = Array.isArray(res.data) ? res.data : [];
        setTransactions(data);

        const donated = data.reduce(
          (sum, t) => sum + parseFloat(t.transaction_amount),
          0
        );
        const used = data
          .filter((t) => t.beneficiary)
          .reduce((sum, t) => sum + parseFloat(t.transaction_amount), 0);
        const general = data
          .filter((t) => !t.beneficiary)
          .reduce((sum, t) => sum + parseFloat(t.transaction_amount), 0);

        setTotalDonated(donated.toFixed(2));
        setAmountUsed(used.toFixed(2));
        setGeneralDonations(general.toFixed(2));

        if (data.length > 0) {
          const lastDate = new Date(
            Math.max(...data.map((t) => new Date(t.transaction_at)))
          );
          setLastDonationDate(lastDate.toLocaleDateString());
        }
        setLoading(false);
      })
      .catch((err) => {
        console.error("Error fetching donation history:", err);
        setLoading(false);
      });
  };

  useEffect(() => {
    fetchDonationHistory();
  }, []);

  if (loading) return <div>Loading donation history...</div>;

  const transactionsArray = Array.isArray(transactions) ? transactions : [];

  return (
    <div className="container mt-4">
      <h3>Donation History</h3>

      {/* Main table */}
      <Table striped bordered hover responsive>
        <thead>
          <tr>
            <th>Amount (₹)</th>
            <th>Date</th>
            <th>Type</th>
            <th>Category</th>
            <th>Handled By</th>
            <th>Status</th>
            <th>Details</th>
          </tr>
        </thead>
        <tbody>
          {transactionsArray.map((t) => (
            <React.Fragment key={t.transaction_id}>
              <tr>
                <td>{parseFloat(t.transaction_amount).toFixed(2)}</td>
                <td>{new Date(t.transaction_at).toLocaleDateString()}</td>
                <td>{t.donation_type}</td>
                <td>{t.donation_category}</td>
                <td>{t.handled_by_name || "--"}</td>
                <td>{t.help_request_status || "--"}</td>
                <td>
                  <Button
                    size="sm"
                    onClick={() =>
                      setExpandedRow(
                        expandedRow === t.transaction_id ? null : t.transaction_id
                      )
                    }
                  >
                    View
                  </Button>
                </td>
              </tr>
              <tr>
                <td colSpan={7} className="p-0 border-0">
                  <Collapse in={expandedRow === t.transaction_id}>
                    <div className="p-3 bg-light">
                      <strong>Transaction ID:</strong> {t.transaction_id} <br />
                      <strong>Donor:</strong> {t.donor_name} <br />
                      <strong>Type:</strong> {t.donation_type} <br />
                      <strong>Category:</strong> {t.donation_category} <br />
                      <strong>Mode:</strong> {t.transaction_mode || "--"} <br />
                      <strong>Beneficiary:</strong>{" "}
                      {t.beneficiary_name
                        ? t.beneficiary_name
                        : !t.beneficiary
                        ? "General Donation (allocated later)"
                        : "General Donation"}
                      <br />
                      <strong>Description:</strong>{" "}
                      {t.help_request_description || "--"} <br />
                      {/* Allocations if general donation */}
                      {t.allocations && t.allocations.length > 0 && (
                        <>
                          <hr />
                          <strong>Allocations:</strong>
                          <ul>
                            {t.allocations.map((a, idx) => (
                              <li key={idx}>
                                {a.allocated_amount} → {a.beneficiary_name}{" "}
                                {a.handled_by_name &&
                                  `(by staff: ${a.handled_by_name})`}
                              </li>
                            ))}
                          </ul>
                        </>
                      )}
                    </div>
                  </Collapse>
                </td>
              </tr>
            </React.Fragment>
          ))}
        </tbody>
      </Table>

      {/* Summary */}
      <Table striped bordered responsive>
        <tbody>
          <tr>
            <td>Total Donated</td>
            <td>{totalDonated}</td>
            <td>Last Donation</td>
            <td>{lastDonationDate}</td>
            <td>Amount Used</td>
            <td>{amountUsed}</td>
            <td>General Donations</td>
            <td>{generalDonations}</td>
          </tr>
          <tr>
            <td colSpan={7}>Remaining Balance</td>
            <td>{(totalDonated - amountUsed).toFixed(2)}</td>
          </tr>
        </tbody>
      </Table>
    </div>
  );
}
