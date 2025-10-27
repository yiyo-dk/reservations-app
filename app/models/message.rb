class Message < ApplicationRecord
  belongs_to :chat
  # Define el remitente como polimórfico (Host o User)
  belongs_to :sender, polymorphic: true

  validates :content, presence: true

  # Turbo Streams: Transmitir el nuevo mensaje al canal del chat
  after_create_commit do
    broadcast_append_to(
      self.chat, # El canal es el propio objeto Chat (usando su ID)
      target: "chat_#{chat.id}_messages", # El ID del contenedor en el HTML
      partial: "messages/message",
      locals: { message: self, current_user: sender } # O el usuario actual para diferenciar
    )
  end
end
