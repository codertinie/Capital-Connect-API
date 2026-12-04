class InstructorsController < ApplicationController
  skip_before_action :authorized, only: [:index]

  def index
    render json: User.where(type: "Instructor")
  end

  def show
    instructor = User.find_by(id: params[:id], type: "Instructor")
    if instructor
      render json: instructor
    else
      render json: { error: "Instructor Not Found" }, status: :not_found
    end
  end

  def update
    instructor = User.find_by(id: params[:id], type: "Instructor")
    if instructor && instructor.update(update_params)
      render json: instructor
    elsif instructor
      render json: {
        status: "error",
        message: instructor.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    else
      render json: { error: "Instructor Not Found" }, status: :not_found
    end
  end

  private

  def update_params
    params.require(:instructor).permit(
      :first_name, :last_name, :birthday, :gender, :phone_number,
      :image_url, :description, :password, :password_confirmation
    )
  end
end
