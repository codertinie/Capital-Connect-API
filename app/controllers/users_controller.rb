class UsersController < ApplicationController
  skip_before_action :authorized

  def create
    @user = User.create(user_params)

    if @user.valid?
      token = encode_token( {user_id: @user.id} )
      render json: {user: @user, token:token}, status: :ok
    else
      render json: { status: 'error', message: @user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end

  end

  def update
    @user = User.find(params[:id])
    if @user.update!(update_params)
      render json: @user
      { message: "Student updated successfully", user: @user }
    else
      render json: { status: "error", message: @user.errors.full_messages.join(", ") }, status: :unprocessable_entity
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
      render json: {error: "User Not Found"}, status: :not_found
    end
  end

  def destroy
    user = User.find_by(id: params[:id])
    user.destroy
    head :no_content
  end


  private

  def update_params
    params.require(:user).permit(:first_name, :last_name, :birthday, :gender, :phone_number, :description, :email, :username, :id, :id_number, :license, :blood_group).tap do |whitelisted| 
      whitelisted[:image_url] = params[:user][:image_url].tempfile if params[:user][:image_url]
    end
  end
  

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :type)
  end
end
