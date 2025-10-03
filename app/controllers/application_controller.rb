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
    if session[:user_id]
      @current_user ||= User.find_by(id: session[:user_id])
    elsif cookies.encrypted[:user_id]
      Rails.logger.debug "se encontro cookie user_id."
      @current_user ||= User.find_by(id: cookies.encrypted[:user_id])
      session[:user_id] = @current_user.id if @current_user
    else
    end
    @current_user
  end
end
