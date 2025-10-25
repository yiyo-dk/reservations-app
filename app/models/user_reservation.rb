class UserReservation < ApplicationRecord
  belongs_to :user
  belongs_to :reservation

  enum status: { pending: "pending", confirmed: "confirmed", cancelled: "cancelled" }, _suffix: true
  scope :pending, -> { where(status: "pending") }

  validates :status, presence: true
end
