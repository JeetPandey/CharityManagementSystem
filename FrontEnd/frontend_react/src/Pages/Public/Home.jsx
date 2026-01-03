import React from "react";
import { useEffect } from "react";
import api from "../Auth/axiosConfig";
import { useNavigate } from "react-router-dom";

import { Container, Row, Col, Card, Carousel, Button } from "react-bootstrap";
import Education_image1 from '../Public/assets/Images/Education_image1.jpeg'
import Education_image2 from '../Public/assets/Images/Education_image2.jpg'
import Education_image3 from '../Public/assets/Images/Education_image3.jpeg'
import Education_image4 from '../Public/assets/Images/Education_image4.png'
import Medical_image1 from '../Public/assets/Images/Medical_image1.jpeg'
import Medical_image2 from '../Public/assets/Images/Medical_image2.jpeg'
import Medical_image3 from '../Public/assets/Images/Medical_image3.jpeg'

// Static placeholder data (can later replace with API)
const campaigns = [
  { title: "Books for Kids", goal: 10000, raised: 6000 },
  { title: "Medical Kits", goal: 20000, raised: 8500 },
];

const stats = {
  donors: 120,
  beneficiaries: 300,
  funds: 500000
};


export default function Home() {
  const navigate = useNavigate();
  useEffect(() => {
    const logoutIfLoggedIn = async () => {
      const role = localStorage.getItem("role");
      if (role) {
        try {
          await api.post("logout/", {});
        } catch (err) {
          console.error("Auto logout failed", err);
        }
        localStorage.clear();
      }
    };
    logoutIfLoggedIn();
  }, []);

  // navigate with role
  const handleNavigate = (role) => {
    navigate("/registration", { state: { role } });
  };

  return (
    <Container fluid className="mt-5 px-3 px-md-5"> {/* smaller padding on mobile */}
      <Row className="justify-content-center">
        <Col lg={10} md={12}>
          {/* Hero Card */}
          <Card className="shadow-sm mb-5 hero-card">
            <Card.Body>
              <h1 className="text-center mb-4 text-primary">
                Welcome to the Online Charity Management
              </h1>

              {/* Hero Carousel */}
              <Carousel className="mb-4">
                {[Education_image1, Education_image2, Education_image3, Medical_image1, Education_image4, Medical_image2, Medical_image3].map((img, idx) => (
                  <Carousel.Item key={idx}>
                    <img className="d-block w-100 carousel-img rounded" src={img} alt={`slide-${idx}`} />
                    <Carousel.Caption>
                      <h5>{["Helping Hands", "Community Service", "Education for All", "Healthcare Support", "Book Distribution for Students", "Medicine Donation", "Medicine Camps"][idx]}</h5>
                      <p>{[
                        "Join us in supporting those in need.",
                        "Be a part of our volunteer programs.",
                        "Support our educational initiatives.",
                        "Medical help for those in need.",
                        "Serving meals to underprivileged families.",
                        "Donations of medicine to underprivileged families.",
                        "Join us as a volunteer for supporting those in need."
                      ][idx]}</p>
                    </Carousel.Caption>
                  </Carousel.Item>
                ))}
              </Carousel>

              {/* Intro Text */}
              <p className="lead text-center">
                We are dedicated to making the world a better place through various charitable activities and initiatives. Join us in our mission to help those in need and create a positive impact in our community.
              </p>
              <p className="text-center">
                Explore our website to learn more about our projects, volunteer opportunities, and how you can contribute to our cause.
              </p>
            </Card.Body>
          </Card>

          {/* Initiatives */}
          <h2 className="text-center text-success mt-5 mb-4">Our Initiatives</h2>
          <Row className="g-3">
            <Col md={4}>
              <Card className="text-center shadow-sm h-100 initiative-card">
                <Card.Body>
                  <h5>📚 Education</h5>
                  <p>Providing free learning resources and scholarships.</p>
                </Card.Body>
              </Card>
            </Col>
            <Col md={4}>
              <Card className="text-center shadow-sm h-100 initiative-card">
                <Card.Body>
                  <h5>🍲 Food & Shelter</h5>
                  <p>Serving meals and offering shelter to the homeless.</p>
                </Card.Body>
              </Card>
            </Col>
            <Col md={4}>
              <Card className="text-center shadow-sm h-100 initiative-card">
                <Card.Body>
                  <h5>🏥 Healthcare</h5>
                  <p>Organizing medical camps and free check-ups.</p>
                </Card.Body>
              </Card>
            </Col>
          </Row>

          {/* Testimonials */}
          <Card className="shadow-sm mt-5 testimonial-card">
            <Card.Body>
              <h2 className="text-center text-info mb-4">What People Say</h2>
              <Carousel indicators={false}>
                {[
                  { text: `"This trust helped me continue my education. I am forever grateful!"`, author: "- A Beneficiary" },
                  { text: `"Volunteering here gave me purpose and joy."`, author: "- A Volunteer" },
                  { text: `"My donations reached the right people. Very transparent work!"`, author: "- A Donor" }
                ].map((item, idx) => (
                  <Carousel.Item key={idx}>
                    <p className="text-center">{item.text}</p>
                    <h6 className="text-center">{item.author}</h6>
                  </Carousel.Item>
                ))}
              </Carousel>
            </Card.Body>
          </Card>

          {/* Events */}
          <Card className="shadow-sm mt-5 event-card">
            <Card.Body>
              <h2 className="text-center text-warning mb-4">Upcoming Events</h2>
              <ul className="list-unstyled text-center">
                <li>📌 Blood Donation Camp - 20th Oct</li>
                <li>📌 Free Medical Checkup - 25th Oct</li>
                <li>📌 Clothes Distribution - 1st Nov</li>
              </ul>
            </Card.Body>
          </Card>

          {/* CTA */}
          <Card className="shadow-sm mt-5 text-center">
            <Card.Body>
              <h2 className="mb-3 text-danger">Get Involved</h2>
              <p className="lead">
                Become a donor, volunteer, or partner today and be part of this journey.
              </p>
              <div className="d-flex flex-wrap justify-content-center gap-3">
                <Button
                  variant="primary"
                  className="px-4"
                  onClick={() => handleNavigate("donor")}
                >
                  Donate Now
                </Button>
                <Button
                  variant="success"
                  className="px-4"
                  onClick={() => handleNavigate("beneficiary")}
                >
                  Join as Beneficiary
                </Button>
              </div>
            </Card.Body>
          </Card>
          {/* Campaigns Section */}
<h2 className="text-center text-primary mt-5 mb-4">Ongoing Campaigns</h2>
<Row className="g-3">
  {campaigns.map((c, idx) => (
    <Col md={6} key={idx}>
      <Card className="shadow-sm h-100">
        <Card.Body>
          <h5>{c.title}</h5>
          <p>Raised ₹{c.raised} of ₹{c.goal}</p>
          <progress value={c.raised} max={c.goal} style={{ width: "100%" }} />
        </Card.Body>
      </Card>
    </Col>
  ))}
</Row>

{/* Impact Stats */}
<Card className="shadow-sm mt-5 text-center">
  <Card.Body>
    <Row>
      <Col>
        <h3>{stats.donors}+</h3>
        <p>Donors</p>
      </Col>
      <Col>
        <h3>{stats.beneficiaries}+</h3>
        <p>Beneficiaries</p>
      </Col>
      <Col>
        <h3>₹{stats.funds.toLocaleString()}</h3>
        <p>Funds Raised</p>
      </Col>
    </Row>
  </Card.Body>
</Card>

        </Col>
      </Row>
    </Container>
  );
}
