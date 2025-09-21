class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      flash[:alert] = "Inicio de sesión exitoso."
      redirect_to root_path
    else
      flash[:alert] = "Hubo problemas para inicar sesión intentalo nuevamente"
      redirect_to root_path
    end
  end

  def destroy
    session[:user_id] = nil
    flash[:alert] = "Has cerrado sesión."

    redirect_to root_path
  end

end
