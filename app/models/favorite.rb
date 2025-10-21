class Favorite < ApplicationRecord
  self.primary_key = :id_fav

  belongs_to :user, foreign_key: :id_user
  belongs_to :reservation, class_name: "Reservation", foreign_key: :res_id

  validates :id_user, presence: true
  validates :res_id, presence: true
  validates :res_id, uniqueness: { scope: :id_user, message: "ya está en tus favoritos" }
end
