class ReservationsController < ApplicationController
  def index
    # Muestra todas las reservas, o las del host actual si quieres
    @reservations = Reservation.all
  end

  def new
    @reservation = Reservation.new
  end

  def create
    @reservation = Reservation.new(reservation_params)
    if @reservation.save
      redirect_to reservations_path, notice: "Reserva creada con éxito!"
    else
      flash.now[:alert] = "Error al crear la reserva."
      render :new
    end
  end

  private

  def reservation_params
    params.require(:reservation).permit(:name, :status, :capacity, :price, :host_id)
  end
end
