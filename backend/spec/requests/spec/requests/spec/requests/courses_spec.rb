require 'rails_helper'

RSpec.describe 'Courses API', type: :request do
  let!(:course) { Course.create!(title: 'Math', code: 'MATH101') }

  it 'lists courses' do
    get '/api/v1/courses'
    expect(response).to have_http_status(:ok)
  end

  it 'shows a course' do
    get "/api/v1/courses/#{course.id}"
    expect(response).to have_http_status(:ok)
  end

  it 'creates a course' do
    post '/api/v1/courses', params: { course: { title: 'History', code: 'HIST101' } }
    expect(response).to have_http_status(:created)
  end

  it 'returns 422 on duplicate code' do
    post '/api/v1/courses', params: { course: { title: 'Dup', code: 'MATH101' } }
    expect(response).to have_http_status(:unprocessable_entity)
  end

  it 'returns 404 for missing course' do
    get '/api/v1/courses/99999'
    expect(response).to have_http_status(:not_found)
  end
end