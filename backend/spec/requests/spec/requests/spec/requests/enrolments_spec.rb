require 'rails_helper'

RSpec.describe 'Enrolments API', type: :request do
  let!(:student) { Student.create!(name: 'Test', student_id: 'S001') }
  let!(:course) { Course.create!(title: 'Math', code: 'MATH101') }

  it 'creates an enrolment' do
    post '/api/v1/enrolments', params: { enrolment: { student_id: student.id, course_id: course.id } }
    expect(response).to have_http_status(:created)
  end

  it 'returns 422 for duplicate enrolment' do
    Enrolment.create!(student: student, course: course)
    post '/api/v1/enrolments', params: { enrolment: { student_id: student.id, course_id: course.id } }
    expect(response).to have_http_status(:unprocessable_entity)
  end

  it 'lists enrolments' do
    get '/api/v1/enrolments'
    expect(response).to have_http_status(:ok)
  end
end