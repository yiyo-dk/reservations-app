class Reservation < ApplicationRecord
  belongs_to :host, class_name: "Host"
  has_many :images, dependent: :destroy
  has_many :reviews
  has_many :user_reservations, dependent: :destroy
  has_many :users, through: :user_reservations

  enum status: { disponible: "disponible", no_disponible: "no_disponible", pausada: "pausada" }, _suffix: true

  validates :name, presence: true
  validates :status, presence: true
  validates :capacity, :price, numericality: { only_integer: true }, allow_nil: true
end

