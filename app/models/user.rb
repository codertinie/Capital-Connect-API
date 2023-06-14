class User < ApplicationRecord
  # Validation for username, email, password, and password confirmation
  # validates :username, presence: true, uniqueness: { case_sensitive: false }, length: { minimum: 6, maximum: 30 }
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z]+)*\.com\z/i, message: "is not a valid email" }

  validates :password, presence: true, length: { minimum: 8 }, confirmation: true
  
  # Encrypt password before saving to database
  has_secure_password
  

  # Define the subclasses for each type of user
  class Admin < User; end
  class Instructor < User; end
  class Student < User; end

  # Define a constant array of valid user types
  VALID_USER_TYPES = %w[Admin Instructor Student].freeze

  # Validate that the user type is valid
  validates :type, inclusion: { in: VALID_USER_TYPES }

  # Custom attribute readers for each type of user
  def admin?
    type == 'Admin'
  end

  def instructor?
    type == 'Instructor'
  end

  def student?
    type == 'Student'
  end

  #relationships

  has_many :bookings

end
