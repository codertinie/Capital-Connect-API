class Student < User
  # Add any additional attributes or methods specific to the Student subclass

  has_many :bookings,  dependent: :destroy
  has_many :instructors, through: :bookings
end