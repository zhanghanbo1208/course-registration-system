require 'rails_helper'

RSpec.describe 'Students API', type: :request do
  let!(:student) { Student.create!(name: 'Test', student_id: 'S001') }

  it 'lists students' do
    get '/api/v1/students'
    expect(response).to have_http_status(:ok)
  end

  it 'shows a student' do
    get "/api/v1/students/#{student.id}"
    expect(response).to have_http_status(:ok)
  end

  it 'creates a student' do
    post '/api/v1/students', params: { student: { name: 'New', student_id: 'S002' } }
    expect(response).to have_http_status(:created)
  end

  it 'returns 422 on duplicate student_id' do
    post '/api/v1/students', params: { student: { name: 'Dup', student_id: 'S001' } }
    expect(response).to have_http_status(:unprocessable_entity)
  end

  it 'returns 404 for missing student' do
    get '/api/v1/students/99999'
    expect(response).to have_http_status(:not_found)
  end
end