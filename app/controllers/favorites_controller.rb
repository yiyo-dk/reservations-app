class FavoritesController < ApplicationController
  before_action :require_user

  def index
    @favorites = current_user.favorites.includes(:reservation)
  end

  def create
    reservation = Reservation.find_by(id: params[:reservation_id])
    unless reservation
      flash[:error] = "Reserva no encontrada"
      return redirect_to root_path
    end

    favorite = current_user.favorites.find_or_initialize_by(res_id: reservation.id)
    if favorite.persisted? || favorite.save
      flash[:alert] = "Agregado a favoritos exitosamente"
    else
      flash[:error] = favorite.errors.full_messages.to_sentence
    end

    redirect_back fallback_location: root_path
  end

  def destroy
    favorite = current_user.favorites.find_by(id_fav: params[:id])
    if favorite&.destroy
      flash[:alert] = "Eliminado de favoritos"
    else
      flash[:error] = "No se pudo eliminar de favoritos"
    end
    redirect_back fallback_location: favorites_path
  end

  private

  def require_user
    unless current_user
      flash[:alert] = "Debes iniciar sesión para usar favoritos"
      redirect_to root_path
    end
  end
end
