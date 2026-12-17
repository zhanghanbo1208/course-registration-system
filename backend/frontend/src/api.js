const BASE_URL = "http://localhost:3000/api/v1";

async function request(path, options = {}) {
  const res = await fetch(`${BASE_URL}${path}`, {
    headers: {
      "Content-Type": "application/json",
      ...options.headers,
    },
    ...options,
  });

  const data = await res.json();

  if (!res.ok) {
    throw data;
  }

  return data;
}

export const api = {
  getStudents: (params = "") => request(`/students${params}`),
  getStudent: (id) => request(`/students/${id}`),
  createStudent: (body) => request("/students", {
    method: "POST",
    body: JSON.stringify(body),
  }),
  updateStudent: (id, body) => request(`/students/${id}`, {
    method: "PATCH",
    body: JSON.stringify(body),
  }),
  deleteStudent: (id) => request(`/students/${id}`, {
    method: "DELETE",
  }),

  getCourses: (params = "") => request(`/courses${params}`),
  getCourse: (id) => request(`/courses/${id}`),
  createCourse: (body) => request("/courses", {
    method: "POST",
    body: JSON.stringify(body),
  }),
  updateCourse: (id, body) => request(`/courses/${id}`, {
    method: "PATCH",
    body: JSON.stringify(body),
  }),
  deleteCourse: (id) => request(`/courses/${id}`, {
    method: "DELETE",
  }),

  getEnrolments: (params = "") => request(`/enrolments${params}`),
  createEnrolment: (body) => request("/enrolments", {
    method: "POST",
    body: JSON.stringify(body),
  }),
  updateEnrolment: (id, body) => request(`/enrolments/${id}`, {
    method: "PATCH",
    body: JSON.stringify(body),
  }),
  deleteEnrolment: (id) => request(`/enrolments/${id}`, {
    method: "DELETE",
  }),
};