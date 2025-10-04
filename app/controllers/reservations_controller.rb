class ReservationsController < ApplicationController
  before_action :require_login, only: [:new, :create]
  
  def index
    if host_logged_in?
      @reservations = current_host.reservations
    else
      redirect_to new_host_session_path, alert: "Debes iniciar sesión como anfitrión"
    end
  end


  def new
    @reservation = current_host.reservations.build
  end

  def create
    @reservation = current_host.reservations.build(reservation_params)
    if @reservation.save
      redirect_to host_profile_path, notice: "Reserva creada exitosamente"
    else
      render :new, status: :unprocessable_entity
    end
  end
  def destroy
    @reservation = current_host.reservations.find(params[:id])
    @reservation.destroy
    redirect_to host_profile_path, notice: "Reserva eliminada correctamente"
  end

  private

  def reservation_params
    params.require(:reservation).permit(:name, :status, :capacity, :price)
  end
end
