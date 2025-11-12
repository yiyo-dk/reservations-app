class Message < ApplicationRecord
  # == MÓDULOS INCLUIDOS ==

  # (BORRAMOS LA LÍNEA 'include Turbo::Streams::Broadcasts' DE AQUÍ)
  # (¡Generaba un conflicto!)

  # ESTA ES LA ÚNICA QUE NECESITAMOS: Nos da acceso al helper 'dom_id'
  include ActionView::RecordIdentifier 

  # == RELACIONES ==
  belongs_to :chat
  belongs_to :sender, polymorphic: true
  
  # == VALIDACIONES ==
  validates :content, presence: true 
  
  # == CALLBACK ==
  # (Seguimos usando nuestro método explícito)
  after_create_commit :broadcast_new_message

  # == MÉTODOS DE INSTANCIA ==
  def sender_name
    case sender
    when User then sender.username
    when Host then sender.hostname
    else "Anon"
    end
  end
  
  private

  def broadcast_new_message
    
    # 1. Definimos el canal (El objeto Chat)
    streamable = self.chat
    
    # 2. Definimos el ID del DIV
    #    (Esto funciona gracias al 'include ActionView::RecordIdentifier')
    target_div = dom_id(self.chat, :messages) 

    # 3. Enviamos el broadcast
    #    Esto ahora usará el 'broadcast_append_to' heredado
    #    de ApplicationRecord, que SÍ funciona.
    broadcast_append_to(
      streamable,
      target: target_div,            # Apunta a 'chat_1_messages'
      partial: "messages/message",  # Renderiza este parcial
      locals: { message: self }     # Pásale este mensaje al parcial
    )
  end
end