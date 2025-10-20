
class HomeController < ApplicationController
  def index
    @searching = false
    @search_results = []
    @search_error = nil
    begin
      if params[:q].present?
        @searching = true
        query = params[:q].strip
        if query.blank?
          @search_error = "Debes ingresar una búsqueda válida"
        else
          @search_results = Reservation.where(status: 'disponible').where("name ILIKE ?", "%#{query}%")
          if @search_results.empty?
            @search_error = nil # Se maneja en la vista
          end
        end
      end
      @reservations = Reservation.where(status: 'disponible')
      @reservations_by_category = @reservations.group_by(&:reservation_type).sort
    rescue StandardError => e
      if @searching
        @search_error = "Error de conexión"
      else
        flash.now[:error] = "Error de conexión"
      end
      @reservations = []
      @reservations_by_category = []
    end
  end
end
