module HostSessionsHelper
  def current_host
    @current_host ||= Host.find_by(id: session[:host_id])
  end

  def host_logged_in?
    current_host.present?
  end
end
