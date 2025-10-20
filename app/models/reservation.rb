class Reservation < ApplicationRecord
  belongs_to :host, class_name: "Host"
  has_many :images, dependent: :destroy
  has_many :reviews

  enum status: { disponible: "disponible", no_disponible: "no_disponible", pausada: "pausada" }, _suffix: true
  
  # Categorías de actividades fitness
  enum reservation_type: {
    fuerza: "fuerza",            
    cardio: "cardio",            
    yoga_pilates: "yoga_pilates",  # 🧘 Yoga, pilates, stretching
    combate: "combate",            # 🥊 Boxeo, artes marciales
    funcional: "funcional",        # ⚡ CrossFit, TRX, boot camp
    baile: "baile",                # 💃 Zumba, bailoterapia
    acuatico: "acuatico",         # 🏊 Natación, aquagym
    bienestar: "bienestar"        # 🧘‍♀️ Meditación, masajes, terapias
  }, _suffix: true, _prefix: :type

  validates :name, presence: true
  validates :status, presence: true
  validates :reservation_type, presence: true
  validate :dates_consistency
  validates :capacity, :price, numericality: { only_integer: true }, allow_nil: true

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

