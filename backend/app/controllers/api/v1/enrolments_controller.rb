class Api::V1::EnrolmentsController < Api::V1::BaseController
  before_action :set_enrolment, only: [:show, :destroy]

  def index
    enrolments = Enrolment.includes(:student, :course).all

    page = (params[:page] || 1).to_i
    per_page = 10
    total = enrolments.count
    enrolments = enrolments.offset((page - 1) * per_page).limit(per_page)

    render json: {
      data: enrolments.as_json(include: [:student, :course]),
      meta: {
        page: page,
        per_page: per_page,
        total: total
      }
    }
  end

  def show
    render json: @enrolment.as_json(include: [:student, :course])
  end

  def create
    enrolment = Enrolment.new(enrolment_params)
    enrolment.save!
    render json: enrolment, status: :created
  end

  def destroy
    @enrolment.destroy
    head :no_content
  end

  private

  def set_enrolment
    @enrolment = Enrolment.find(params[:id])
  end

  def enrolment_params
    params.require(:enrolment).permit(:student_id, :course_id)
  end
end