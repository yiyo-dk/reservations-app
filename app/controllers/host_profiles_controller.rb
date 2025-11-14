class HostProfilesController < ApplicationController
  before_action :require_host_logged_in, except: [:super_admin_edit, :super_admin_update]

  def show
    @host = current_host
    @reservations = @host.reservations
    @pending_user_reservations = UserReservation
                                 .pending
                                 .joins(:reservation)
                                 .where(reservations: { host_id: @host.id })
                                 .includes(:user, :reservation)
                                 .to_a
    # Cargar reseñas que han dejado los usuarios para este host
    @review_hosts = @host.review_hosts.includes(:user).order(created_at: :desc)
  end

  def edit
    @host = current_host
  end

  def super_admin_edit
    @host = Host.find(params[:id])
  end
  def update
    @host = current_host
    if @host.update(host_params_edit)
      redirect_to host_profile_path, notice: "Tu perfil se actualizó correctamente."
    else
      flash.now[:alert] = @host.errors.full_messages.join(", ")
      render :edit
    end
  end

  def super_admin_update
    @host = Host.find(params[:id])
    if @host.update(host_params_edit)
      redirect_to super_admins_path, notice: "El perfil del host se actualizó correctamente."
    else
      flash.now[:alert] = @host.errors.full_messages.join(", ")
      render :super_admin_edit
    end
  end

  private

  def require_host_logged_in
    unless current_host
      redirect_to new_host_session_path, alert: "Debes iniciar sesión primero"
    end
  end

  def host_params_edit
    permitted = [:hostname, :email, :profile_picture_url]
    if params[:host][:password].present?
      permitted << :password
      permitted << :password_confirmation
    end
    params.require(:host).permit(permitted)
  end
end
