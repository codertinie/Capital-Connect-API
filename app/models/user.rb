class User < ApplicationRecord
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

  # Use Active Model has_secure_password for all users
  has_secure_password
end
