import { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import { api } from "../api";

export default function StudentsPage() {
  const [students, setStudents] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    api.getStudents()
      .then((data) => setStudents(data))
      .catch((err) => setError(err.message || "Failed to load students"))
      .finally(() => setLoading(false));
  }, []);

  if (loading) return <p>Loading...</p >;
  if (error) return <p>{error}</p >;

  return (
    <div style={{ padding: "1rem" }}>
      <h1>Students</h1>
      <Link to="/students/new">Add Student</Link>
      {students.length === 0 ? (
        <p>No students yet.</p >
      ) : (
        <ul>
          {students.map((student) => (
            <li key={student.id}>
              <Link to={`/students/${student.id}`}>
                {student.name} ({student.student_id})
              </Link>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}