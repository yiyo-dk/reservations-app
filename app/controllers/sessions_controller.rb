class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      if params[:remember_me] == "1"
        cookies.encrypted[:user_id] =
          {
            value: user.id,
            expires: 1.year.from_now
          }
      else
        session[:user_id] = user.id
      end
      flash[:alert] = "Inicio de sesión exitoso."
      redirect_to root_path
    else
      flash[:alert] = "Hubo problemas para inicar sesión intentalo nuevamente"
      redirect_to root_path
    end
  end

  def destroy
    if cookies.encrypted[:user_id]
      cookies.delete(:user_id)
    end
    session[:user_id] = nil
    flash[:alert] = "Has cerrado sesión."

    redirect_to root_path
  end

end
