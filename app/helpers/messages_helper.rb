module MessagesHelper
  
  # Esta función es llamada por _message.html.erb
  # y SÍ tiene acceso a los métodos del ApplicationController
  def message_css(message)
    # Definimos quién es el que está viendo la página
    current_sender = current_host || current_user 

    # Comparamos el sender polimórfico del mensaje con el "actual"
    message.sender == current_sender ? "message-sent" : "message-received"
  end

  # Tu otro helper message_class ya no es necesario si usas message_css
  # ...

  def message_sender_name(message)
    sender = message.sender
    return "Sistema" unless sender

    if sender.respond_to?(:username) && sender.username.present?
      sender.username
    elsif sender.respond_to?(:hostname) && sender.hostname.present?
      sender.hostname
    else
      sender.to_s # Fallback
    end
  end
end