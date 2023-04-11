class User < ApplicationRecord
  self.inheritance_column = :_type_disabled # Disable the default STI column to use the "type" column instead
  # Define the different user types as subclasses of the User class
  class Admin < User
  end

  class Instructor < User
  end

  class Student < User
  end
end
