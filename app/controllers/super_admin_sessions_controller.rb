class SuperAdminSessionsController < ApplicationController
  def new
    @super_admin = SuperAdmin.new
  end

  def create
    @super_admin = SuperAdmin.find_by(email: params[:email])
    if @super_admin&.authenticate(params[:password])
      session[:super_admin_id] = @super_admin.id
      redirect_to super_admins_path
    else
      @super_admin ||= SuperAdmin.new(email: params[:email])
      flash.now[:alert] = "Correo o contraseña incorrectos"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:super_admin_id] = nil
    redirect_to root_path
  end
end
