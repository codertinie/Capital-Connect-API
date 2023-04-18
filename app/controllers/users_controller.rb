class UsersController < ApplicationController
  def create
    @user = User.create(user_params)

    if @user.valid?
      token = encode_token( {user_id: @user.id} )
      render json: {user: @user, token:token}, status: :ok
    else
      render json: { status: 'error', message: @user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    end

    # user = User.new(user_params)
    # if user.save
    #   render json: { status: 'success', message: 'User created successfully.' }, status: :created
    # else
    #   render json: { status: 'error', message: user.errors.full_messages.join(', ') }, status: :unprocessable_entity
    # end
  end

  def login
    @user = User.find_by(email: login_params[:email])

    if @user && @user.authenticate(login_params[:password])
      token = encode_token({ user_id: @user.id })
      render json: {user: @user, token:token}, status: :ok
    else
      render json: { error: "Invalid email or password"}, status: :unprocessable_entity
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


  private

  def login_params
    params.require(:user).permit(:email, :password)
  end

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :type)
  end
end
