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
      flash.now[:alert] = "Hubo un error al crear la cuenta"
      render :new, status: :unprocessable_entity
    end
  end

  private

  def host_params
    params.require(:host).permit(:hostname, :email, :password, :password_confirmation)
  end
end
