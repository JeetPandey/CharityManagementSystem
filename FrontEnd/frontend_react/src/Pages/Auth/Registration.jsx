import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import api from "../Auth/axiosConfig";
import { Form, Button, Container, Row, Col } from "react-bootstrap";

const initialState = {
  firstName: "",
  middleName: "",
  lastName: "",
  sex: "",
  age: "",
  occupation: "",
  state: "",
  city: "",
  area: "",
  pinNumber: "",
  street: "",
  phoneNumber: "",
  email: "",
  helpType: "",
  role: "",
  qualification: "",
  joiningDate: null,
  password: "",
  confirmPassword: "",
};

const validate = (values) => {
  const errors = {};

  // Common required fields
  if (!values.firstName) errors.firstName = "First name is required";
  if (!values.sex) errors.sex = "Gender is required";
  if (!values.age || isNaN(values.age) || values.age < 1)
    errors.age = "Valid age is required";
  if (!values.state) errors.state = "State is required";
  if (!values.city) errors.city = "City is required";
  if (!values.pinNumber || !/^\d{6}$/.test(values.pinNumber))
    errors.pinNumber = "Valid 6-digit pin is required";
  if (!values.phoneNumber || !/^\d{10}$/.test(values.phoneNumber))
    errors.phoneNumber = "Valid 10-digit phone is required";
  if (!values.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(values.email))
    errors.email = "Valid email is required";
  if (!values.role) errors.role = "Please select a role";

  if (!values.password) {
    errors.password = "Password is required";
  }
  if (!values.confirmPassword) {
    errors.confirmPassword = "Please confirm your password";
  } else if (values.confirmPassword !== values.password) {
    errors.confirmPassword = "Passwords do not match";
  }

  // Role-specific required fields
  if (values.role === "Beneficiary" && !values.helpType) {
    errors.helpType = "Type of help is required";
  }
  if (values.role === "Donor" && !values.occupation) {
    errors.occupation = "Occupation is required";
  }
  if (values.role === "Staff" && !values.qualification) {
    errors.qualification = "Qualification is required";
  }

  return errors;
};

export default function Registration() {
  const [values, setValues] = useState(initialState);
  const [errors, setErrors] = useState({});
  const [submitted, setSubmitted] = useState(false);
  const navigate = useNavigate();

  const handleChange = (e) => {
    const { name, value } = e.target;

    if (name === "role" && value === "Staff") {
      const now = new Date();
      const istOffset = 5.5 * 60 * 60 * 1000;
      const istDate = new Date(now.getTime() + istOffset);
      const today = istDate.toISOString().split("T")[0];
      setValues((prev) => ({ ...prev, [name]: value, joiningDate: today }));
    } else {
      setValues((prev) => ({ ...prev, [name]: value }));
    }
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    const validationErrors = validate(values);
    setErrors(validationErrors);
    setSubmitted(true);

    if (Object.keys(validationErrors).length === 0) {
      try {
        const payload = {
          first_name: values.firstName,
          mid_name: values.middleName,
          last_name: values.lastName,
          phone: values.phoneNumber,
          email: values.email,
          gender: values.sex,
          age: values.age,
          role: values.role,
          state: values.state,
          city: values.city,
          area: values.area,
          pin: values.pinNumber,
          password: values.password,
          occupation: values.occupation,
          helpType: values.helpType,
          qualification: values.qualification,
        };

        const res = await api.post("register/", payload);
        alert(`Registration successful! Your UserID is: ${res.data.user_id}`);
        localStorage.setItem("user_id", res.data.user_id);
        localStorage.setItem("role", res.data.role);
        localStorage.setItem("first_name", res.data.first_name || "");

        if (values.role === "Beneficiary") navigate("/upload-docs");
        setValues(initialState);
        setSubmitted(false);
      } catch (error) {
        console.error("Registration failed:", error.response?.data || error.message);
        alert(
          "Registration failed: please try again " +
            JSON.stringify(error.response?.data || error.message)
        );
      }
    }
  };

  return (
    <Container style={{ maxWidth: 600, marginTop: 40 }}>
      <h2 className="mb-4 text-center">Registration Form</h2>
      <Form onSubmit={handleSubmit}>
        <Row>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="firstName">
              <Form.Label>
                First Name <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="firstName"
                value={values.firstName}
                onChange={handleChange}
                isInvalid={submitted && !!errors.firstName}
              />
              <Form.Control.Feedback type="invalid">
                {errors.firstName}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="middleName">
              <Form.Label>Middle Name</Form.Label>
              <Form.Control
                name="middleName"
                value={values.middleName}
                onChange={handleChange}
              />
            </Form.Group>
          </Col>
        </Row>

        <Form.Group className="mb-3" controlId="lastName">
          <Form.Label>Last Name</Form.Label>
          <Form.Control
            name="lastName"
            value={values.lastName}
            onChange={handleChange}
          />
        </Form.Group>

        <Row>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="sex">
              <Form.Label>
                Gender <span className="text-danger">*</span>
              </Form.Label>
              <Form.Select
                name="sex"
                value={values.sex}
                onChange={handleChange}
                isInvalid={submitted && !!errors.sex}
              >
                <option value="">Select</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
              </Form.Select>
              <Form.Control.Feedback type="invalid">
                {errors.sex}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="age">
              <Form.Label>
                Age <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="age"
                type="number"
                value={values.age}
                onChange={handleChange}
                isInvalid={submitted && !!errors.age}
              />
              <Form.Control.Feedback type="invalid">
                {errors.age}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
        </Row>

        <Row>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="state">
              <Form.Label>
                State <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="state"
                value={values.state}
                onChange={handleChange}
                isInvalid={submitted && !!errors.state}
              />
              <Form.Control.Feedback type="invalid">
                {errors.state}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="city">
              <Form.Label>
                City <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="city"
                value={values.city}
                onChange={handleChange}
                isInvalid={submitted && !!errors.city}
              />
              <Form.Control.Feedback type="invalid">
                {errors.city}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
        </Row>

        <Row>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="area">
              <Form.Label>Area</Form.Label>
              <Form.Control
                name="area"
                value={values.area}
                onChange={handleChange}
              />
            </Form.Group>
          </Col>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="pinNumber">
              <Form.Label>
                Pin Number <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="pinNumber"
                value={values.pinNumber}
                onChange={handleChange}
                isInvalid={submitted && !!errors.pinNumber}
              />
              <Form.Control.Feedback type="invalid">
                {errors.pinNumber}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
        </Row>

        <Form.Group className="mb-3" controlId="street">
          <Form.Label>Street</Form.Label>
          <Form.Control
            name="street"
            value={values.street}
            onChange={handleChange}
          />
        </Form.Group>

        <Row>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="phoneNumber">
              <Form.Label>
                Phone Number <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="phoneNumber"
                value={values.phoneNumber}
                onChange={handleChange}
                isInvalid={submitted && !!errors.phoneNumber}
              />
              <Form.Control.Feedback type="invalid">
                {errors.phoneNumber}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
          <Col md={6}>
            <Form.Group className="mb-3" controlId="email">
              <Form.Label>
                Email <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="email"
                value={values.email}
                onChange={handleChange}
                isInvalid={submitted && !!errors.email}
              />
              <Form.Control.Feedback type="invalid">
                {errors.email}
              </Form.Control.Feedback>
            </Form.Group>
          </Col>
        </Row>

        {/* Password fields */}
        <Form.Group className="mb-3" controlId="password">
          <Form.Label>
            Password <span className="text-danger">*</span>
          </Form.Label>
          <Form.Control
            type="password"
            name="password"
            value={values.password}
            maxLength={6}
            onChange={handleChange}
            isInvalid={submitted && !!errors.password}
          />
          <Form.Control.Feedback type="invalid">
            {errors.password}
          </Form.Control.Feedback>
        </Form.Group>

        <Form.Group className="mb-3" controlId="confirmPassword">
          <Form.Label>
            Confirm Password <span className="text-danger">*</span>
          </Form.Label>
          <Form.Control
            type="password"
            name="confirmPassword"
            maxLength={6}
            value={values.confirmPassword}
            onChange={handleChange}
            isInvalid={submitted && !!errors.confirmPassword}
          />
          <Form.Control.Feedback type="invalid">
            {errors.confirmPassword}
          </Form.Control.Feedback>
        </Form.Group>

        {/* Role Selection */}
        <Form.Group className="mb-4" controlId="role">
          <Form.Label>
            Register as: <span className="text-danger">*</span>
          </Form.Label>
          <div>
            <Form.Check
              inline
              type="radio"
              name="role"
              label="Beneficiary"
              value="Beneficiary"
              checked={values.role === "Beneficiary"}
              onChange={handleChange}
              isInvalid={submitted && !!errors.role}
              className="me-3"
            />
            <Form.Check
              inline
              type="radio"
              name="role"
              label="Donor"
              value="Donor"
              checked={values.role === "Donor"}
              onChange={handleChange}
              isInvalid={submitted && !!errors.role}
              className="me-3"
            />
            <Form.Check
              inline
              type="radio"
              name="role"
              label="Staff"
              value="Staff"
              checked={values.role === "Staff"}
              onChange={handleChange}
              isInvalid={submitted && !!errors.role}
            />
          </div>
          <Form.Control.Feedback type="invalid">{errors.role}</Form.Control.Feedback>
        </Form.Group>

        {/* Extra for Beneficiary */}
        {values.role === "Beneficiary" && (
          <Form.Group className="mb-3" controlId="helpType">
            <Form.Label>
              Help Type <span className="text-danger">*</span>
            </Form.Label>
            <Form.Select
              name="helpType"
              value={values.helpType}
              onChange={handleChange}
              isInvalid={submitted && !!errors.helpType}
            >
              <option value="" disabled>
                -- Select Type of Help --
              </option>
              <option value="MedicalHelp">Medical Help</option>
              <option value="EducationalHelp">Educational Help</option>
            </Form.Select>
            <Form.Control.Feedback type="invalid">
              {errors.helpType}
            </Form.Control.Feedback>
          </Form.Group>
        )}

        {/* Extra for Donor */}
        {values.role === "Donor" && (
          <Form.Group className="mb-3" controlId="occupation">
            <Form.Label>
              Occupation <span className="text-danger">*</span>
            </Form.Label>
            <Form.Control
              name="occupation"
              value={values.occupation}
              onChange={handleChange}
              isInvalid={submitted && !!errors.occupation}
            />
            <Form.Control.Feedback type="invalid">
              {errors.occupation}
            </Form.Control.Feedback>
          </Form.Group>
        )}

        {/* Extra for Staff */}
        {values.role === "Staff" && (
          <>
            <Form.Group className="mb-3" controlId="qualification">
              <Form.Label>
                Qualification <span className="text-danger">*</span>
              </Form.Label>
              <Form.Control
                name="qualification"
                value={values.qualification}
                onChange={handleChange}
                isInvalid={submitted && !!errors.qualification}
              />
              <Form.Control.Feedback type="invalid">
                {errors.qualification}
              </Form.Control.Feedback>
            </Form.Group>
            <input type="hidden" name="joiningDate" value={values.joiningDate || ""} />
          </>
        )}

        <div className="d-grid gap-2 mt-4">
          <Button variant="primary" type="submit">
            Register
          </Button>
        </div>
      </Form>
    </Container>
  );
}
