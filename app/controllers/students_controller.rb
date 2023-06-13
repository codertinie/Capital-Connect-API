class StudentsController < ApplicationController
  skip_before_action :authorized, only: [:index, :show]

  def index
    render json: Student.all
  end

  def show
    student = Student.find_by(id: params[:id])
    if student
      render json: student
    else
      render json: {error: "Student Not Found"}, status: :not_found
    end
  end

  def update
    student = Student.find(params[:id])
    if student.update(update_params)
      render json: student
      { message: "Student updated successfully" }
    else
      render json: { status: "error", message: student.errors.full_messages.join(", ") }, status: :unprocessable_entity
    end
  end
  
  def destroy
    student = Student.find_by(id: params[:id])
    student.destroy
    head :no_content
  end
  

  private

  def update_params
    params.require(:student).permit(:first_name, :last_name, :birthday, :gender, :phone_number, :image_url, :description, :email, :username)
  end
  
end
