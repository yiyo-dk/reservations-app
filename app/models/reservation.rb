class Reservation < ApplicationRecord
  #CHAT 
  has_one :chat, dependent: :destroy


  belongs_to :host, class_name: "Host"
  has_many :images, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :histories, dependent: :nullify
  has_many :user_reservations, dependent: :destroy
  has_many :users, through: :user_reservations
  # Favorited by users
  has_many :favorites, foreign_key: :res_id, dependent: :destroy
  has_many :favorited_by, through: :favorites, source: :user

  enum status: { disponible: "disponible", no_disponible: "no_disponible", pausada: "pausada" }, _suffix: true
  
  # Categorías de actividades fitness
  enum reservation_type: {
    fuerza: "fuerza",            
    cardio: "cardio",            
    yoga_pilates: "yoga_pilates",  
    combate: "combate",            
    funcional: "funcional",      
    baile: "baile",                
    acuatico: "acuatico",       
    bienestar: "bienestar"      
  }, _suffix: true, _prefix: :type

  validates :name, presence: true
  validates :status, presence: true
  validates :reservation_type, presence: true
  validate :dates_consistency
  validates :capacity, numericality: { only_integer: true }, allow_nil: true

  private

  def dates_consistency
    return if start_date.blank? && end_date.blank?

    if start_date.blank? || end_date.blank?
      errors.add(:base, "Ambas fechas de inicio y fin deben estar presentes")
      return
    end

    if end_date < start_date
      errors.add(:end_date, "debe ser posterior o igual a la fecha de inicio")
    end
  end
end

