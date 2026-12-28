class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_one :cart
  has_and_belongs_to_many :favorite_drinks, class_name: 'Drink'

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, format: URI::MailTo::EMAIL_REGEXP, uniqueness: true
  validates :password, length:  { minimum: 15 }

  # Override so that the first access will create it
  def cart
    super || create_cart
  end

  def to_s
    email_address.split('@').first
  end
end
