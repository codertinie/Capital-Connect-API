class Instructor < User
  # Add any additional attributes or methods specific to the Instructor subclass

  has_many :bookings,  dependent: :destroy
  has_many :students, through: :bookings
  has_many :flights_schedules, dependent: :destroy
end