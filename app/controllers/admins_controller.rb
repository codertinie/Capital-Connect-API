class AdminsController < ApplicationController
  def index
    render json: User.where(type: "Admin")
  end

  def show
    admin = User.find_by(id: params[:id], type: "Admin")
    if admin
      render json: admin
    else
      render json: { error: "Admin Not Found" }, status: :not_found
    end
  end

  def update
    admin = User.find_by(id: params[:id], type: "Admin")
    if admin && admin.update(update_params)
      render json: admin
    elsif admin
      render json: {
        status: "error",
        message: admin.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    else
      render json: { error: "Admin Not Found" }, status: :not_found
    end
  end

  private

  def update_params
    params.require(:admin).permit(
      :first_name, :last_name, :birthday, :gender, :phone_number,
      :image_url, :description, :password, :password_confirmation
    )
  end
end
