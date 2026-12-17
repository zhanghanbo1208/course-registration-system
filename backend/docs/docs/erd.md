# ER Diagram

Student ||--o{ Enrolment : has
Course  ||--o{ Enrolment : has

students
- id
- name
- student_id (unique)
- created_at
- updated_at

courses
- id
- title
- code (unique)
- created_at
- updated_at

enrolments
- id
- student_id (foreign key, on delete cascade)
- course_id (foreign key, on delete cascade)
- created_at
- updated_at
- unique(student_id, course_id)