class UserReservation < ApplicationRecord
  belongs_to :user
  belongs_to :reservation

  enum status: { pendiente: "pendiente", confirmada: "confirmada", cancelada: "cancelada" }, _suffix: true

  validates :status, presence: true
end
