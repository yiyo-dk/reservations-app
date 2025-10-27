# app/controllers/chats_controller.rb
class ChatsController < ApplicationController
  # Supongamos que tienes un método current_user y current_host que identifica al usuario logeado

  # Muestra todas las conversaciones del usuario/host logeado
  def index
    if current_host
      @chats = current_host.chats.includes(:user, :reservation)
    elsif current_user
      @chats = current_user.chats.includes(:host, :reservation)
    else
      redirect_to root_path, alert: "Debes iniciar sesión."
    end
  end

  # Muestra una conversación específica
  def show
    @chat = Chat.find(params[:id])
    # Asegúrate de que el usuario/host logeado sea parte del chat
    unless @chat.host == current_host || @chat.user == current_user
      redirect_to chats_path, alert: "Acceso no autorizado al chat."
      return
    end

    @messages = @chat.messages.order(created_at: :asc)
    @message = Message.new # Para el formulario de nuevo mensaje
  end

  # Crea un nuevo chat si no existe (al hacer clic en "Contactar")
  def create
    reservation = Reservation.find(chat_params[:reservation_id])
    host = reservation.host
    user = User.find(chat_params[:user_id]) # Asegúrate de que este user_id viene de la reserva

    @chat = Chat.find_or_create_by!(host: host, user: user, reservation: reservation)

    redirect_to @chat
  rescue ActiveRecord::RecordNotFound
    redirect_back fallback_location: root_path, alert: "Reserva o Usuario no encontrado."
  end

  private

  def chat_params
    # Asegúrate de que los parámetros necesarios se envíen
    params.require(:chat).permit(:reservation_id, :user_id)
  end
end
