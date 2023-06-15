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
    @user = User.find_by(id: params[:id])
  
    # Authenticate the password
    unless @user.authenticate(params[:user][:password])
      render json: { status: "error", message: "Incorrect password" }, status: :unprocessable_entity
      return
    end
  
    if @user.update(update_params)
      render json: { message: "User updated successfully", user: @user }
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
    User.find_by(id: params[:id])&.destroy
    head :no_content
  end

  def update_password
    user = User.find_by(email: params[:email]) 

    # Verify the current password
    if user&.authenticate(params[:currentPassword])
      # Check if the new password matches the confirmation
      if params[:newPassword] == params[:confirmPassword]
        user.password = params[:newPassword]

        if user.save
          # Password successfully updated
          render json: { message: 'Password updated successfully' }
        else
          # Failed to update the password
          render json: { error: 'Failed to update the password' }, status: :unprocessable_entity
        end
      else
        # New password and confirmation do not match
        render json: { error: 'New password and confirmation do not match' }, status: :unprocessable_entity
      end
    else
      # Incorrect current password
      render json: { error: 'Incorrect current password' }, status: :unprocessable_entity
    end
  end



  private

  def update_params
    params.require(:user).permit(:first_name, :last_name, :birthday, :gender, :phone_number, :description, :email, :username, :id, :id_number, :license, :password, :password_confirmation)
  end
  

  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation, :type)
  end
end
