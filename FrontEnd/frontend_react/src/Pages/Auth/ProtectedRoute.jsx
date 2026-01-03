import React from "react";
import { Navigate } from "react-router-dom";

export default function ProtectedRoute({ children, role, allowedRoles = [] }) {
  // if no role → redirect to home
  if (!role) {
    return <Navigate to="/" replace />;
  }

  // if role is not in allowedRoles → redirect
  if (!allowedRoles.includes(role.toLowerCase())) {
    return <Navigate to="/" replace />;
  }

  // else → show child page
  return children;
}
