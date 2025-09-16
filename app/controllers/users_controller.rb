class UsersController < ApplicationController
  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to root_path, notice: "Usuario creado exitosamente."
    else
      render :form
    end
  end
  private
  
  def user_params
    params.require(:user).permit(:username, :email, :password)
  end
end
