class HostsController < ApplicationController
  def new
    @host = Host.new
  end

  def create
    @host = Host.new(host_params)
    if @host.save
      # No iniciamos sesión automáticamente si queremos redirigir sin login
      # session[:host_id] = @host.id  
      redirect_to root_path, notice: "Cuenta de host creada con éxito. Por favor, inicia sesión."
    else
      # Guardar errores en flash para mostrarlos en el modal
      flash[:host_errors] = @host.errors.full_messages
      redirect_to root_path(open_host_register: true)
    end
  end

  def destroy
    @host = Host.find(params[:id])
    if @host.destroy
      redirect_to super_admins_path, notice: "Host eliminado exitosamente."
    else
      redirect_to super_admins_path, alert: "No se pudo eliminar el host."
    end
  end

  private

  def host_params
    params.require(:host).permit(:hostname, :email, :password, :password_confirmation)
  end
end
