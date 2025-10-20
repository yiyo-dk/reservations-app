class HomeController < ApplicationController
  def index
    begin
      # Obtener todas las reservas disponibles agrupadas por reservation_type
      @reservations = Reservation.where(status: 'disponible')
      @reservations_by_category = @reservations.group_by(&:reservation_type).sort
    rescue StandardError => e
      flash.now[:error] = "Error de conexión"
      @reservations = []
      @reservations_by_category = []
    end
  end
end
