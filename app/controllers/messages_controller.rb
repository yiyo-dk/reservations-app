# ...existing code...
class MessagesController < ApplicationController
  def create
    @chat = Chat.find(params[:chat_id])
    sender = current_host || current_user

    return head :forbidden unless [@chat.host, @chat.user].include?(sender)

    @message = @chat.messages.build(message_params)
    @message.sender = sender

    respond_to do |format|
      if @message.save
        format.turbo_stream
        format.html { redirect_to chat_path(@chat), status: :see_other, notice: "Mensaje enviado." }
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace("message_form",
            partial: "messages/form",
            locals: { chat: @chat, message: @message }),
            status: :unprocessable_entity
        end
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  private

  def message_params
    params.require(:message).permit(:content)
  end
end
# ...existing code...