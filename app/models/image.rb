class Image < ApplicationRecord
  belongs_to :reservation

  validates :url, presence: true
end