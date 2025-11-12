class History < ApplicationRecord
  belongs_to :user
  belongs_to :reservation, optional: true

  validates :name, :reservation_type, :start_date, :end_date, presence: true
end

