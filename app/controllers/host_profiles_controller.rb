class HostProfilesController < ApplicationController
  before_action :require_host_logged_in

  def show
    @host = current_host
    @reservations = @host.reservations
    @pending_user_reservations = UserReservation
                              .pending
                              .joins(:reservation)
                              .where(reservations: { host_id: @host.id })
                              .includes(:user, :reservation)
                              .to_a
  end

  private

  def require_host_logged_in
    unless current_host
      redirect_to new_host_sessions_path, alert: "Debes iniciar sesión primero"
    end
  end
end
