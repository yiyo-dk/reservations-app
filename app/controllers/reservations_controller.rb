class ReservationsController < ApplicationController
  before_action :require_login  # si usas autenticación
  before_action :set_host

  def index
    @reservations = @host.reservations
  end

  def new
    @reservation = Reservation.new
  end

  def create
    @reservation = current_host.reservations.build(reservation_params)
    if @reservation.save
      redirect_to my_reservations_path, notice: "Reserva creada correctamente"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @reservation = current_host.reservations.find(params[:id])
    if @reservation.update(reservation_params)
      redirect_to my_reservations_path, notice: "Disponibilidad actualizada correctamente"
    else
      redirect_to my_reservations_path, alert: "No se pudo actualizar la reserva"
    end
  end

  def destroy
    @reservation = current_host.reservations.find(params[:id])
    @reservation.destroy
    redirect_to my_reservations_path, notice: "Reserva eliminada correctamente"
  end

  private

  def set_host
    @host = current_host
  end

  def reservation_params
    params.require(:reservation).permit(:name, :status, :capacity, :price, :reservation_type, :start_date, :end_date, :more_info)
  end
end
