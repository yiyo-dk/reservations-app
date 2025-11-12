class Message < ApplicationRecord
  belongs_to :chat
  belongs_to :sender, polymorphic: true
  validates :content, presence: true 
  after_create_commit -> { broadcast_append_to chat }
   def sender_name
    # Si es polimórfico:
    case sender
    when User then sender.username
    when Host then sender.hostname
    else "Anon"
    end

    # Si sigues con user/host directos:
    # user&.username || host&.hostname || "Anon"
  end
  
end
