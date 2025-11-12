class Chat < ApplicationRecord
  # Un chat debe tener un Host, un User y una Reservation
  belongs_to :host
  belongs_to :user
  belongs_to :reservation

  # Un chat tiene muchos mensajes
  has_many :messages, dependent: :destroy
  #after_create_commit -> {broadcast_append_to chat}
  # Validar que solo se crea si el user está asociado a la reservation (Opcional, pero buena práctica)
  # validate :user_must_be_associated_with_reservation

  # private
  # def user_must_be_associated_with_reservation
  #   unless reservation.users.include?(user)
  #     errors.add(:user, "debe ser un usuario de la reserva para iniciar el chat")
  #   end
  # end
end
