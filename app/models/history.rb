class History < ApplicationRecord
  belongs_to :user
  belongs_to :reservation, optional: true

  validates :name, :reservation_type, :date, :time, presence: true
end

