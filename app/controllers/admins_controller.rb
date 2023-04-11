class AdminsController < ApplicationController

  def index
    render json: Admin.all
  end

  def show
    admin = Admin.find_by(id: params[:id])
    if admin
      render json: admin
    else
      render json: {error: "Admin Not Found"}, status: :not_found
    end
  end

  def update
    admin = Admin.find(params[:id])
    if admin.update(update_params)
      render json: admin
      { message: "Admin updated successfully" }
    else
      render json: { status: "error", message: admin.errors.full_messages.join(", ") }, status: :unprocessable_entity
    end
  end

  private

  def update_params
    params.require(:admin).permit(:first_name, :last_name, :birthday, :gender, :phone_number, :image_url, :description, :password, :password_confirmation)
  end

end
