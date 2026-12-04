class StudentsController < ApplicationController
  def index
    render json: User.where(type: "Student")
  end

  def show
    student = User.find_by(id: params[:id], type: "Student")
    if student
      render json: student
    else
      render json: { error: "Student Not Found" }, status: :not_found
    end
  end

  def update
    student = User.find_by(id: params[:id], type: "Student")
    if student && student.update(update_params)
      render json: student
    elsif student
      render json: {
        status: "error",
        message: student.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    else
      render json: { error: "Student Not Found" }, status: :not_found
    end
  end

  private

  def update_params
    params.require(:student).permit(
      :first_name, :last_name, :birthday, :gender, :phone_number,
      :image_url, :description, :email, :username
    )
  end
end
