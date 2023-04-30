class Instructor < User
  # Add any additional attributes or methods specific to the Instructor subclass

  has_many :bookings
end