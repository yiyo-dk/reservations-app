class User < ApplicationRecord
  #History
  has_many :histories, dependent: :destroy
  #CHAT
  has_many :chats, dependent: :destroy
  has_many :messages, as: :sender

  has_secure_password
  # reseñas a hosts
  has_many :review_hosts, dependent: :destroy

  has_many :reviews, dependent: :destroy

  has_many :user_reservations, dependent: :destroy
  has_many :reservations, through: :user_reservations
  # Favorites
  has_many :favorites, foreign_key: :id_user, dependent: :destroy
  has_many :favorite_reservations, through: :favorites, source: :reservation

  validates :username, presence: { message: "El nombre de usuario no puede estar vacío" },
                       uniqueness: { message: "El nombre de usuario ya está en uso" },
                       length: { maximum: 30, message: "El nombre de usuario no puede tener más de 30 caracteres" }

  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, 
                            message: "El formato del correo electrónico no es válido" },
                    uniqueness: { message: "El correo electrónico ya está en uso" },
                    presence: { message: "El correo electrónico no puede estar vacío" }

  validates :password, presence: { message: "La contraseña no puede estar vacía" },
                       length: { minimum: 6, message: "La contraseña debe tener al menos 6 caracteres" },
                       on: :create

  validates :password, length: { minimum: 6, message: "La contraseña debe tener al menos 6 caracteres" },
                       allow_blank: true,
                       on: :update
end
