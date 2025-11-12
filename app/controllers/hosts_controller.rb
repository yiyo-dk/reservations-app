class HostsController < ApplicationController
  def new
    @host = Host.new
  end

  def create
    @host = Host.new(host_params)
    if @host.save
      session[:host_id] = @host.id  # lo logueamos automáticamente
      redirect_to reservations_path, notice: "Cuenta de host creada con éxito"
    else
      # Guardar errores en flash para mostrarlos en el modal
      flash[:host_errors] = @host.errors.full_messages
      redirect_to root_path(open_host_register: true)
    end
  end

  private

  def host_params
    params.require(:host).permit(:hostname, :email, :password, :password_confirmation)
  end
end
