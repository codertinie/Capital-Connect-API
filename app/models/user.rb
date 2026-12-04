class User < ApplicationRecord
  # The type column is a role field, not a Single Table Inheritance discriminator.
  self.inheritance_column = :_type_disabled

  has_secure_password

  VALID_USER_TYPES = %w[Admin Instructor Student].freeze

  validates :type, inclusion: { in: VALID_USER_TYPES }

  def admin?
    type == "Admin"
  end

  def instructor?
    type == "Instructor"
  end

  def student?
    type == "Student"
  end
end
