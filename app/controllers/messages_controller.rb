# app/controllers/messages_controller.rb
class MessagesController < ApplicationController
  def create
    @chat = Chat.find(params[:chat_id])
    
    # Determinar el remitente (sender)
    sender = current_host || current_user
    
    # Asegúrate de que el remitente sea parte del chat
    unless @chat.host == sender || @chat.user == sender
      return head :forbidden
    end

    @message = @chat.messages.build(message_params.merge(sender: sender))

    if @message.save
      # No necesitamos una respuesta HTML o redirect, Turbo se encarga de la actualización
      # La línea after_create_commit en el modelo Message ya hace la transmisión
      redirect_to chat_path(@chat), status: :see_other, notice: "Mensaje enviado."
    else
      # Manejo de errores (puedes enviar un Turbo Stream para mostrar errores)
      render turbo_stream: turbo_stream.replace("message_form", partial: "messages/form",
       locals: { chat: @chat, message: @message }), 
             status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
