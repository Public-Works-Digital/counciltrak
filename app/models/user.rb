class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :municipality_follows, dependent: :destroy
  has_many :municipalities, through: :municipality_follows

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true

  enum :role, { user: 0, admin: 1 }

  def admin?
    role == "admin"
  end
end
