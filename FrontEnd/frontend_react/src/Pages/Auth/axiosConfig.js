import axios from "axios";

const api = axios.create({
  baseURL: "http://127.0.0.1:8000/api/",
  withCredentials: true, // crucial to send session cookies
});

// Get CSRF token from cookie
export const getCSRFToken = () => {
  const name = "csrftoken=";
  const cookies = decodeURIComponent(document.cookie).split(";");
  for (let cookie of cookies) {
    cookie = cookie.trim();
    if (cookie.startsWith(name)) return cookie.substring(name.length);
  }
  return null;
};

// Automatically attach CSRF token
api.interceptors.request.use((config) => {
  const csrf = getCSRFToken();
  if (csrf) config.headers["X-CSRFToken"] = csrf;
  return config;
});

export default api;
