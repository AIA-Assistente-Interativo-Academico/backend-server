class User < ApplicationRecord
  has_secure_password

  has_many :subjects, dependent: :destroy
  has_many :certificates, dependent: :destroy
  has_many :appointments, dependent: :destroy

  validates :email,
            presence: true,
            uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :password,
            length: { minimum: 6 },
            if: -> { new_record? || password.present? }

  validates :password_confirmation,
            presence: true,
            if: -> { new_record? || password.present? }
end