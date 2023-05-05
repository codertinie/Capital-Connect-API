class InstructorsController < ApplicationController
  skip_before_action :authorized, only: [:index, :show]
  def index
    render json: Instructor.all
  end

  def show
    instructor = Instructor.find_by(id: params[:id])
    if instructor
      render json: instructor
    else
      render json: {error: "Instructor Not Found"}, status: :not_found
    end
  end

  def update
    instructor = Instructor.find(params[:id])
    if instructor.update(update_params)
      render json: instructor
      { message: "Student updated successfully" }
    else
      render json: { status: "error", message: instructor.errors.full_messages.join(", ") }, status: :unprocessable_entity
    end
  end
  
  
  

  private

  def update_params
    params.require(:instructor).permit(:first_name, :last_name, :birthday, :gender, :phone_number, :image_url, :description, :password, :password_confirmation)
  end
end
