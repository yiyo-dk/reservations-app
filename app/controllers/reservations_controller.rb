class ReservationsController < ApplicationController
  before_action :require_login, only: [:new, :create]
  
  def index
    if host_logged_in?
      @reservations = current_user.reservations
    end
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
