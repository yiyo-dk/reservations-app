class HomeController < ApplicationController
  def index
    @reservations = Reservation.where(status: 'disponible')
  rescue StandardError => e
    flash.now[:error] = "Error de conexión"
    @reservations = []
  end
end
