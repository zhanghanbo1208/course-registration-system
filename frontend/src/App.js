import { BrowserRouter, Routes, Route, Link } from "react-router-dom";
import StudentsPage from "./pages/StudentsPage";
import StudentDetailPage from "./pages/StudentDetailPage";
import StudentNewPage from "./pages/StudentNewPage";
import StudentEditPage from "./pages/StudentEditPage";
import CoursesPage from "./pages/CoursesPage";
import CourseDetailPage from "./pages/CourseDetailPage";
import CourseNewPage from "./pages/CourseNewPage";
import CourseEditPage from "./pages/CourseEditPage";
import EnrolmentsPage from "./pages/EnrolmentsPage";
import EnrolmentNewPage from "./pages/EnrolmentNewPage";
import EnrolmentEditPage from "./pages/EnrolmentEditPage";

export default function App() {
  return (
    <BrowserRouter>
      <nav style={{ padding: "1rem", borderBottom: "1px solid #ccc" }}>
        <Link to="/students" style={{ marginRight: "1rem" }}>Students</Link>
        <Link to="/courses" style={{ marginRight: "1rem" }}>Courses</Link>
        <Link to="/enrolments">Enrolments</Link>
      </nav>

      <Routes>
        <Route path="/students" element={<StudentsPage />} />
        <Route path="/students/new" element={<StudentNewPage />} />
        <Route path="/students/:id" element={<StudentDetailPage />} />
        <Route path="/students/:id/edit" element={<StudentEditPage />} />

        <Route path="/courses" element={<CoursesPage />} />
        <Route path="/courses/new" element={<CourseNewPage />} />
        <Route path="/courses/:id" element={<CourseDetailPage />} />
        <Route path="/courses/:id/edit" element={<CourseEditPage />} />

        <Route path="/enrolments" element={<EnrolmentsPage />} />
        <Route path="/enrolments/new" element={<EnrolmentNewPage />} />
        <Route path="/enrolments/:id/edit" element={<EnrolmentEditPage />} />
      </Routes>
    </BrowserRouter>
  );
}