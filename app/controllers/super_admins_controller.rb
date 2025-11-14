class SuperAdminsController < ApplicationController
  before_action :authenticate_super_admin!

  def index
    @users = User.order(created_at: :desc)
    @hosts = Host.order(created_at: :desc)
    @reservations = Reservation.includes(:host).order(created_at: :desc)
  end

  private

  def authenticate_super_admin!
    redirect_to root_path, alert: "Acceso denegado." unless session[:super_admin_id].present?
  end
end