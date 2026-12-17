# Table descriptions

## students
Purpose: store student information.
Key columns: id, name, student_id.
Relationships: has many enrolments, has many courses through enrolments.

## courses
Purpose: store course information.
Key columns: id, title, code.
Relationships: has many enrolments, has many students through enrolments.

## enrolments
Purpose: join table between students and courses.
Key columns: id, student_id, course_id.
Relationships: belongs to student, belongs to course.
A student cannot enrol in the same course more than once.