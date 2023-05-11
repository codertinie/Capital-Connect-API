class Student < User
  # Add any additional attributes or methods specific to the Student subclass

  has_many :bookings
  has_many :instructors, through: :bookings
end