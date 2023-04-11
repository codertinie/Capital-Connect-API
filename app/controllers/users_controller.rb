class UsersController < ApplicationController
  def create
    user = User.new(user_params)
    if user.save
      render json: { status: 'success', message: 'User created successfully.' }, status: :created
    else
      render json: { status: 'error', message: user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :type)
  end
end
