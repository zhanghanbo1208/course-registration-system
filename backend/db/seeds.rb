student = Student.find_or_create_by!(student_id: "S001") do |s|
  s.name = "Zhang Hanbo"
end

course = Course.find_or_create_by!(code: "MATH101") do |c|
  c.title = "Calculus"
end

Enrolment.find_or_create_by!(student: student, course: course)