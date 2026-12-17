class Api::V1::StudentsController < Api::V1::BaseController
  before_action :set_student, only: [:show, :update, :destroy]

  def index
    students = Student.all

    if params[:filter].present?
      students = students.where("name LIKE ?", "%#{params[:filter]}%")
    end

    sort_column = params[:sort] || "id"
    sort_direction = params[:direction] == "desc" ? "DESC" : "ASC"
    students = students.order("#{sort_column} #{sort_direction}")

    page = (params[:page] || 1).to_i
    per_page = 10
    total = students.count
    students = students.offset((page - 1) * per_page).limit(per_page)

    render json: {
      data: students,
      meta: {
        page: page,
        per_page: per_page,
        total: total
      }
    }
  end

  def show
    render json: @student
  end

  def create
    student = Student.new(student_params)
    student.save!
    render json: student, status: :created
  end

  def update
    @student.update!(student_params)
    render json: @student
  end

  def destroy
    @student.destroy
    head :no_content
  end

  private

  def set_student
    @student = Student.find(params[:id])
  end

  def student_params
    params.require(:student).permit(:name, :student_id)
  end
end