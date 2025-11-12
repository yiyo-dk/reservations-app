class HostSessionsController < ApplicationController
  def new
    # muestra el formulario de login
  end


  def create
    host = Host.find_by(email: params[:email])
    if host && host.authenticate(params[:password])
      session[:host_id] = host.id
      redirect_to host_profile_path, notice: "Sesión iniciada como host"
    else
      flash[:host_login_error] = "Correo o contraseña incorrectos"
      redirect_to root_path(open_host_login: true)
    end
  end

  def destroy
    session[:host_id] = nil
    redirect_to root_path, notice: "Sesión cerrada correctamente"
  end
end
