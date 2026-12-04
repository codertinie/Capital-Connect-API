class User < ApplicationRecord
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

# These top-level subclasses are required by Rails Single Table Inheritance.
# The users.type column stores "Admin", "Instructor", or "Student".
class Admin < User
end

class Instructor < User
end

class Student < User
end
