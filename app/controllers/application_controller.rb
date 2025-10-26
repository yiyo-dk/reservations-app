class ApplicationController < ActionController::Base
  helper_method :current_user, :host_logged_in?, :current_host
  include SessionsHelper

  # Host
  def host_logged_in?
    current_host.present?
  end

  def current_host
    if session[:host_id]
      @current_host ||= Host.find_by(id: session[:host_id])
    elsif cookies.encrypted[:host_id]
      Rails.logger.debug "se encontro cookie host_id"
      @current_host || Host.find_by(id: cookies.encrypted[:host_id])
      session[:host_id] = @current_host.id if @current_host
    end
    @current_host
  end

  def require_login
    redirect_to new_host_session_path, alert: "Debes iniciar sesión" unless host_logged_in?
  end

  private
  # user
  def current_user
    if session[:user_id]
      @current_user ||= User.find_by(id: session[:user_id])
    elsif cookies.encrypted[:user_id]
      Rails.logger.debug "se encontro cookie user_id."
      @current_user ||= User.find_by(id: cookies.encrypted[:user_id])
      session[:user_id] = @current_user.id if @current_user
    end
    @current_user
  end
end
