class ReviewHost < ApplicationRecord
  self.primary_key = 'revh_id'

  belongs_to :user
  belongs_to :host

  validates :rating, inclusion: { in: 1..5 }, allow_nil: true
  validates :title, presence: true
end
