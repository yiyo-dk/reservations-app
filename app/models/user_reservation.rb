class UserReservation < ApplicationRecord
  belongs_to :user
  belongs_to :reservation

  enum status: { pending: "pending", confirmed: "confirmed", cancelled: "cancelled" }, _suffix: true
  scope :pending, -> { where(status: "pending") }

  validates :status, presence: true
  after_create :add_to_history

  private

  def add_to_history
    History.create!(
      user: user,
      reservation: reservation,
      name: reservation.name,
      reservation_type: reservation.reservation_type,
      start_date: reservation.start_date,
      end_date: reservation.end_date
    )
  end
end

