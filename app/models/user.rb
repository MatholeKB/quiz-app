class User < ApplicationRecord
  has_secure_password validations: true

  # Rails 8.1 requires explicit typed enum declaration
  enum :role, { player: "player", admin: "admin" }

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
