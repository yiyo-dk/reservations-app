class Host < ApplicationRecord
  has_secure_password
  
  #CHAT
  has_many :chats, dependent: :destroy
  has_many :messages, as: :sender 

  has_many :reservations, dependent: :destroy
  has_many :review_hosts, dependent: :destroy

  validates :hostname, presence: { message: "El nombre de host no puede estar vacío" },
                       length: { maximum: 30, message: "El nombre de host no puede tener más de 30 caracteres" }

  validates :email, presence: { message: "El correo electrónico no puede estar vacío" },
                    format: { with: URI::MailTo::EMAIL_REGEXP, 
                    message: "El formato del correo electrónico no es válido" },
                    uniqueness: { message: "El correo electrónico ya está en uso" }

  validates :password, presence: { message: "La contraseña no puede estar vacía" },
                       length: { minimum: 6, message: "La contraseña debe tener al menos 6 caracteres" },
                       on: :create

  validates :password, length: { minimum: 6, message: "La contraseña debe tener al menos 6 caracteres" },
                       allow_blank: true,
                       on: :update
end

