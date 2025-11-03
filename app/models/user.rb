class User < ApplicationRecord
  has_secure_password

  validates :name, presence: true, length: {minimum: 2, maximum: 50}

  with_options if: :password_required? do
    validates :password, password: true
    validates :password, length: {minimum: 10, maximum: 16, message: "must be between 10 and 16 characters"}
  end

  private

  def password_required?
    password.present?
  end
end
