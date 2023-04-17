class UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      render json: { status: 'success', message: 'User created successfully.' }, status: :created
    else
      render json: { status: 'error', message: user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  # def show
  #   current_user = User.find(session[:user_id])
  #   render json: current_user
  # end

  def index
    render json: User.all
  end

  def show
    user = User.find_by(id: params[:id])
    if user
      render json: user
    else
      render json: {error: "User Not Found"}, status: :not_found
    end
  end


  private

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :type)
  end
end
