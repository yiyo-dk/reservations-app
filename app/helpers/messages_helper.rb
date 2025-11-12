module MessagesHelper
  def message_class(message, current_user)
    message.sender == current_user ? "message-sent" : "message-received"
  end
  def message_css(message)
    # Polimórfico:
    message.sender.is_a?(Host) ? "message-sent" : "message-received"

    # O con user/host directos:
    # message.host_id.present? ? "message-sent" : "message-received"
  end
  def message_sender_name(message)
    sender = message.sender
    return "Sistema" unless sender

    if sender.respond_to?(:username) && sender.username.present?
      sender.username
    elsif sender.respond_to?(:hostname) && sender.hostname.present?
      sender.hostname
    else
      sender.to_s
    end
  end
end