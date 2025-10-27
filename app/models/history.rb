class History < ApplicationRecord
  belongs_to :user

  validates :name, :reservation_type, :start_date, :end_date, presence: true
end

