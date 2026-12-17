# Task 6 API

Base path: /api/v1

## Students
- GET    /api/v1/students        list, filter, sort, paginate
- GET    /api/v1/students/:id    show
- POST   /api/v1/students        create
- PATCH  /api/v1/students/:id    update
- DELETE /api/v1/students/:id    delete

## Courses
- GET    /api/v1/courses
- GET    /api/v1/courses/:id
- POST   /api/v1/courses
- PATCH  /api/v1/courses/:id
- DELETE /api/v1/courses/:id

## Enrolments
- GET    /api/v1/enrolments
- GET    /api/v1/enrolments/:id
- POST   /api/v1/enrolments
- DELETE /api/v1/enrolments/:id

## Example
curl http://localhost:3000/api/v1/students
## Error response

Validation errors return HTTP 422 with this JSON shape:

{
  "error": {
    "code": "validation_error",
    "message": "Record invalid",
    "details": {}
  }
}

Missing records return HTTP 404.