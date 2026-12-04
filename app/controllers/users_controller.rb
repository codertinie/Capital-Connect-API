class UsersController < ApplicationController
  skip_before_action :authorized, only: [:create]

  def create
    @user = User.new(user_params)

    if @user.save
      token = encode_token(user_id: @user.id)
      render json: {
        user: UserSerializer.new(@user),
        token: token,
        jwt: token
      }, status: :created
    else
      render json: {
        status: "error",
        message: @user.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def update
    @user = User.find(params[:id])

    if @user.update(update_params)
      render json: @user
    else
      render json: {
        status: "error",
        message: @user.errors.full_messages.join(", ")
      }, status: :unprocessable_entity
    end
  end

  def index
    render json: User.all
  end

  def show
    user = User.find_by(id: params[:id])

    if user
      render json: user
    else
      render json: { error: "User Not Found" }, status: :not_found
    end
  end

  private

  def update_params
    params.require(:user).permit(
      :first_name, :last_name, :birthday, :gender, :phone_number,
      :image_url, :description, :email, :username
    )
  end

  def user_params
    params.require(:user).permit(
      :username, :email, :password, :password_confirmation, :type
    )
  end
end
