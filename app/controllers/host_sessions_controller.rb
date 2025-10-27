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
      flash.now[:alert] = "Correo o contraseña incorrectos"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:host_id] = nil
    redirect_to root_path, notice: "Sesión cerrada correctamente"
  end
end
