class SessionsController < ApplicationController

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      render json: {id: user.id, email:user.email, type: user.type}, status: :created
    else
      render json: {error: "Invalid email or password"}, status: :unauthorized
    end
  end

  def show
    current_user = User.find(session[:user_id])
    render json: current_user
  end

end
