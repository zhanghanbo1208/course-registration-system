class Api::V1::BaseController < ApplicationController
  skip_before_action :verify_authenticity_token

  rescue_from ActiveRecord::RecordNotFound do
    render json: {
      error: {
        code: "not_found",
        message: "Record not found"
      }
    }, status: :not_found
  end

  rescue_from ActiveRecord::RecordInvalid do |e|
    render json: {
      error: {
        code: "validation_error",
        message: e.message,
        details: e.record.errors
      }
    }, status: :unprocessable_entity
  end
end