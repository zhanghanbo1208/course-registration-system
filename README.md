# Course Registration System



A full-stack course registration application built with Ruby on Rails backend and React frontend.



## Features

- Manage students: create, view, edit and delete

- Manage courses: create, view, edit and delete

- Manage enrolments: create, view, edit and delete

- RESTful JSON API backend

- React client with list, detail, create and edit pages



## Project Structure

- `backend/` — Ruby on Rails API, models, controllers, migrations and routes

- `frontend/` — React application, pages and API request module



## Backend Setup

1\. Open terminal in `backend`

2\. Run `bundle install`

3\. Run `rails db:create`

4\. Run `rails db:migrate`

5\. Run `rails db:seed`

6\. Run `rails server`

7\. Backend runs at `http://localhost:3000`



## Frontend Setup

1\. Open terminal in `frontend`

2\. Run `npm install`

3\. Run `npm start`

4\. Frontend runs at `http://localhost:3001`



## API Endpoints

- `/students`

- `/courses`

- `/enrolments`



## Notes

The code for both backend and frontend is complete. Local runtime testing is limited by the installed Ruby environment.

## Tests

Backend:
cd backend
rspec

Frontend:
cd frontend
npm test

## ER Diagram

- Student: id, name, email, created_at, updated_at
- Course: id, title, code, created_at, updated_at
- Enrolment: id, student_id, course_id, created_at, updated_at

Relationships:
- Student has many Enrolments
- Course has many Enrolments
- Enrolment belongs to Student and Course

## ER Diagram
```mermaid
erDiagram
  STUDENTS ||--o{ ENROLMENTS : "has many"
  COURSES ||--o{ ENROLMENTS : "has many"

  STUDENTS {
    bigint id PK
    string name
    string student_id UK
    datetime created_at
    datetime updated_at
  }

  COURSES {
    bigint id PK
    string title
    string code UK
    datetime created_at
    datetime updated_at
  }

  ENROLMENTS {
    bigint id PK
    bigint student_id FK
    bigint course_id FK
    datetime created_at
    datetime updated_at
  }
```

Notes:
- `students.student_id` is unique.
- `courses.code` is unique.
- Each pair `(student_id, course_id)` in `enrolments` is unique.
- Deleting a student or course removes related enrolments.