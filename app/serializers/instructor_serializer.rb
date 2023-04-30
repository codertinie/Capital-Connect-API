class InstructorSerializer < ActiveModel::Serializer
  attributes :id, :first_name, :last_name, :birthday, :gender, :email, :phone_number

  has_many :bookings
end
