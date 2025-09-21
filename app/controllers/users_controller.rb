class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      flash[:alert] = "Usuario creado exitosamente."
      redirect_to root_path
    else
      flash[:alert] = @user.errors.full_messages.map { |msg| msg.split(" ", 2).last }.join(", ")
      redirect_to new_user_path
    end
  end

  private
  
  def user_params
    params.require(:user).permit(:username, :email, :password)
  end
end
