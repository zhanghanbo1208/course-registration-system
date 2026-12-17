class Api::V1::CoursesController < Api::V1::BaseController
  before_action :set_course, only: [:show, :update, :destroy]

  def index
    courses = Course.all

    if params[:filter].present?
      courses = courses.where("title LIKE ?", "%#{params[:filter]}%")
    end

    sort_column = params[:sort] || "id"
    sort_direction = params[:direction] == "desc" ? "DESC" : "ASC"
    courses = courses.order("#{sort_column} #{sort_direction}")

    page = (params[:page] || 1).to_i
    per_page = 10
    total = courses.count
    courses = courses.offset((page - 1) * per_page).limit(per_page)

    render json: {
      data: courses,
      meta: {
        page: page,
        per_page: per_page,
        total: total
      }
    }
  end

  def show
    render json: @course
  end

  def create
    course = Course.new(course_params)
    course.save!
    render json: course, status: :created
  end

  def update
    @course.update!(course_params)
    render json: course
  end

  def destroy
    @course.destroy
    head :no_content
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :code)
  end
end