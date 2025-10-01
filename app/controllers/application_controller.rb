class ApplicationController < ActionController::Base
  helper_method :current_user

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
