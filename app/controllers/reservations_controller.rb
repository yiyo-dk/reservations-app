class ReservationsController < ApplicationController
  before_action :require_login, 
                except: [:reserve_shopping_cart, :reserve, :detailed_info, :user_index, :update_date, :update_date, 
                         :update, :destroy_super_admin]
  before_action :set_host, 
                except: [:reserve_shopping_cart, :reserve, :detailed_info, :user_index, :update_date, :update_date, 
                         :update, :destroy_super_admin]

  def index
    @reservations = @host.reservations
    @pending_user_reservations = UserReservation
                                 .pending
                                 .joins(:reservation)
                                 .where(reservations: { host_id: @host.id })
                                 .includes(:user, :reservation)
                                 .to_a
  end

  def new
    @reservation = Reservation.new
  end

  def create
    @reservation = current_host.reservations.build(reservation_params)
    if @reservation.save
      # Crear imágenes si se proporcionaron URLs
      if params[:reservation][:image_urls].present?
        params[:reservation][:image_urls].reject(&:blank?).each do |url|
          @reservation.images.create(url: url)
        end
      end
      redirect_to host_profile_path, notice: "Reserva creada correctamente"
    else
      render :new, status: :unprocessable_entity
    end
  end
  def user_index
    @reservations = current_user.reservations.includes(:host, :images).order(start_date: :desc)
  end
  def reserve_shopping_cart
    shopping_cart = session[:shopping_cart] || {}
    ActiveRecord::Base.transaction do
      shopping_cart.each_key do |reservation_id|
        reservation = Reservation.find(reservation_id)
        user_reservation = UserReservation.new(user: current_user, reservation: reservation, status: "pending")
        unless user_reservation.save
          raise ActiveRecord::Rollback, "No se pudo guardar la reserva para el ID #{reservation_id}"
        end
      end
    end

    session[:shopping_cart] = {}
    flash[:alert] = "Todas las reservas en el carrito se han realizado con éxito y están pendientes de confirmación."
    redirect_to root_path
  rescue => e
    flash[:alert] = "No se pudieron procesar todas las reservas: #{e.message}"
    redirect_to root_path
  end

  def reserve
    @reservation = Reservation.find(params[:id])
    if request.get?
      return
    end

    @user_reservation = UserReservation.new(user: current_user, reservation: @reservation, status: "pending")

    if @user_reservation.save
      flash[:alert] = "Reserva realizada con éxito y está pendiente de confirmación."
      redirect_to root_path
    else
      flash[:alert] = "No se pudo realizar la reserva. Inténtalo de nuevo."
      redirect_to root_path
    end
  end

  def confirm_reserve
    @user_reservation = UserReservation.find_by(id: params[:user_reservation_id])

    if @user_reservation.nil?
      redirect_to host_profile_path, alert: "No se encontró la reserva."
      return
    end

    if @user_reservation.update(status: "confirmed")
      redirect_to host_profile_path, notice: "Reserva confirmada"
    else
      redirect_to host_profile_path, alert: "No se pudo actualizar la reserva"
    end
  end

  def cancel_reserve
    @user_reservation = UserReservation.find_by(id: params[:user_reservation_id])

    if @user_reservation.nil?
      redirect_to host_profile_path, alert: "No se encontró la reserva."
      return
    end

    if @user_reservation.update(status: "cancelled")
      redirect_to host_profile_path, notice: "Reserva cancelada"
    else
      redirect_to host_profile_path, alert: "No se pudo actualizar la reserva"

    end
  end

  def detailed_info
    @reservation = Reservation.find(params[:id])
  end
  def update_date
    # Cargar la reserva según el tipo de usuario
    if current_user
      @reservation = current_user.reservations.find(params[:id])
    else
      redirect_to root_path, alert: "Debes iniciar sesión para actualizar la reserva"
      return
    end

    # Solo permite actualizar start_date y end_date
    if @reservation.update(reservation_params.slice(:start_date, :end_date))
      redirect_to user_reservations_path, notice: 'Reserva reagendada con éxito.'
    else
      flash.now[:alert] = "Error al reagendar: #{@reservation.errors.full_messages.join(', ')}"
      render :edit, status: :unprocessable_entity
    end
  end

  def update
    if current_host
      @reservation = current_host.reservations.find(params[:id])
      if @reservation.update(reservation_params)
        redirect_to host_profile_path, notice: "Reserva actualizada correctamente"
      else
        redirect_to host_profile_path, 
                    alert: "No se pudo actualizar la reserva: #{@reservation.errors.full_messages.join(', ')}"
      end
    elsif current_user
      # Los usuarios actualizan sus UserReservation, no la Reservation directamente
      @user_reservation = current_user.user_reservations.find_by(reservation_id: params[:id])
      if @user_reservation&.reservation&.update(reservation_params.slice(:start_date, :end_date))
        redirect_to user_reservations_path, notice: 'Reserva actualizada con éxito.'
      else
        redirect_to user_reservations_path, alert: "No se pudo actualizar la reserva"
      end
    else
      redirect_to root_path, alert: "Debes iniciar sesión"
    end
  end

  def destroy
    @reservation = current_host.reservations.find(params[:id])
    @reservation.destroy
    redirect_to host_profile_path, notice: "Reserva eliminada correctamente"
  end

  def destroy_super_admin
    @reservation = Reservation.find(params[:id])
    @reservation.destroy
    redirect_to super_admins_path, notice: "Reserva eliminada correctamente"
  end

  private

  def set_host
    @host = current_host
  end
  def authorize_user_for_reservation!
    # Verifica si el usuario actual está asociado a esta reserva
    unless @reservation.users.include?(current_user)
      redirect_to user_reservations_path, alert: "No tienes permiso para modificar esta reserva."
    end
    # Opcional: Verifica si el estado permite reagendar
    # unless @reservation.disponible_status?
    #   redirect_to user_reservations_path, alert: "Esta reserva no se puede reagendar en su estado actual."
    # end
  end

  def reservation_params
    params.require(:reservation).permit(:name, :status, :capacity, :reservation_type, :start_date, :end_date, 
                                        :more_info)
  end
end
