import React, { useState } from "react";
import "bootstrap/dist/css/bootstrap.min.css";
import emailjs from "emailjs-com";

export default function Contact() {
  const [feedback, setFeedback] = useState({
    name: "",
    email: "",
    message: "",
  });

  const handleChange = (e) => {
    const { name, value } = e.target;
    setFeedback({ ...feedback, [name]: value });
  };

  const handleSubmit = (e) => {
    e.preventDefault();

    emailjs
      .send(
        "service_vrgfzwu",   // Replace with your EmailJS Service ID
        "template_008hfj3",  //my  EmailJS Template ID
        {
          from_name: feedback.name,
          from_email: feedback.email,
          message: feedback.message,
        },
        "mtawMTpTl4mq66weU"    // Replace with your EmailJS Public Key
      )
      .then(
        (result) => {
          alert("✅ Feedback sent successfully!");
          setFeedback({ name: "", email: "", message: "" });
        },
        (error) => {
          console.error(error.text);
          alert("❌ Failed to send feedback. Try again later.");
        }
      );
  };

  return (
    <div className="container my-5">
      <div className="row justify-content-center">
        {/* Contact Info */}
        <div className="col-md-5">
          <div className="card shadow p-4 mb-4">
            <h2 className="text-center text-primary">📞 Contact Us</h2>
            <p className="mt-3">
              If you have any questions, suggestions, or would like to get
              involved with our charitable activities, feel free to reach out.
            </p>
            <p><strong>Email:</strong> pandeyjeet910@gmail.com</p>
            <p><strong>Phone:</strong> +91 8777357996</p>
            <p><strong>Address:</strong> Jain Nagar Karala, Delhi North-West - 110081</p>
          </div>
        </div>

        {/* Feedback Form */}
        <div className="col-md-6">
          <div className="card shadow p-4">
            <h2 className="text-center text-success">💬 Send Feedback</h2>
            <form onSubmit={handleSubmit} className="mt-3">
              <div className="mb-3">
                <label className="form-label">Name</label>
                <input
                  type="text"
                  name="name"
                  value={feedback.name}
                  onChange={handleChange}
                  className="form-control"
                  placeholder="Enter your name"
                  required
                />
              </div>

              <div className="mb-3">
                <label className="form-label">Email</label>
                <input
                  type="email"
                  name="email"
                  value={feedback.email}
                  onChange={handleChange}
                  className="form-control"
                  placeholder="Enter your email"
                  required
                />
              </div>

              <div className="mb-3">
                <label className="form-label">Message</label>
                <textarea
                  name="message"
                  value={feedback.message}
                  onChange={handleChange}
                  className="form-control"
                  rows="4"
                  placeholder="Write your feedback here..."
                  required
                ></textarea>
              </div>

              <button type="submit" className="btn btn-success w-100">
                Submit Feedback
              </button>
            </form>
          </div>
        </div>
      </div>
    </div>
  );
}
