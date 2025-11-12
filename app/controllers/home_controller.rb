
class HomeController < ApplicationController
  def index
    @user = User.new  # Para el formulario de registro
    @searching = false
    @search_query = nil
    @search_error = nil
    begin
      if params[:q].present?
        @searching = true
        @search_query = params[:q].strip
        if @search_query.blank?
          @search_error = "Debes ingresar una búsqueda válida"
          @reservations = Reservation.where(status: 'disponible')
        else
          # Filtrar reservas por nombre que coincidan con la búsqueda
          @reservations = Reservation.where(status: 'disponible').where("name ILIKE ?", "%#{@search_query}%")
          if @reservations.empty?
            @search_error = "No se encontraron coincidencias para '#{@search_query}'"
          end
        end
      else
        @reservations = Reservation.where(status: 'disponible')
      end
      # Agrupar por categoría (filtrará automáticamente si hay búsqueda)
      @reservations_by_category = @reservations.group_by(&:reservation_type).sort
    rescue StandardError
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
