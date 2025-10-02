class ApplicationController < ActionController::Base
  helper_method :current_user, :host_logged_in?
  include SessionsHelper


  def host_logged_in?
    current_user.present?
  end

  def require_login
    redirect_to host_login_path, alert: "Debes iniciar sesión" unless host_logged_in?
  end

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
end
