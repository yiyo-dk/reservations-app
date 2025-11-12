class Message < ApplicationRecord
  belongs_to :chat
  belongs_to :sender, polymorphic: true
  validates :content, presence: true 
  after_create_commit -> { broadcast_append_to chat }

  
end
