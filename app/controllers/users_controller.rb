class UsersController < ApplicationController
  before_action :require_user_logged_in, only: [:edit, :update]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      flash[:alert] = "Usuario creado exitosamente."
      redirect_to root_path
    else
      # Renderiza la vista de home con el modal abierto mostrando errores
      @searching = false
      @search_query = nil
      @search_error = nil
      @reservations = Reservation.where(status: 'disponible')
      @reservations_by_category = @reservations.group_by(&:reservation_type).sort
      render 'home/index', status: :unprocessable_entity
    end
  end

  # --- Nuevos métodos para editar perfil ---
  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(user_params_edit)
      redirect_to root_path, notice: "Tu perfil se actualizó correctamente."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :edit
    end
  end

  def edit_super_admin
    @user = User.find(params[:id])
  end

  def update_super_admin
    @user = User.find(params[:id])
    if @user.update(user_params_edit)
      redirect_to super_admins_path, notice: "Usuario actualizado exitosamente."
    else
      flash.now[:alert] = @user.errors.full_messages.join(", ")
      render :edit_super_admin
    end
  end

  def destroy
    @user = User.find(params[:id])
    if @user.destroy
      redirect_to super_admins_path, notice: "Usuario eliminado exitosamente."
    else
      redirect_to super_admins_path, alert: "No se pudo eliminar el usuario."
    end
  end

  private

  def user_params
    params.require(:user).permit(:username, :email, :password)
  end

  # Solo para edición, permitimos password opcional
  def user_params_edit
    permitted = [:username, :email, :profile_picture_url]
    if params[:user][:password].present?
      permitted << :password
      permitted << :password_confirmation
    end
    params.require(:user).permit(permitted)
  end

  # Redirige si no hay user loggeado
  def require_user_logged_in
    redirect_to root_path, alert: "Debes iniciar sesión para editar tu perfil." unless current_user
  end
end
