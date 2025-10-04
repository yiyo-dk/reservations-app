class ApplicationController < ActionController::Base
  helper_method :current_user, :host_logged_in?, :current_host
  include SessionsHelper

  # Host
  def host_logged_in?
    current_host.present?
  end
  def current_host
    @current_host ||= Host.find(session[:host_id]) if session[:host_id]
  end

  def require_login
    redirect_to new_host_session_path, alert: "Debes iniciar sesión" unless host_logged_in?
  end

  private
  # user
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
end
