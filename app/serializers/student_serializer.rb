class StudentSerializer < ActiveModel::Serializer
  attributes :id, :first_name, :last_name, :birthday, :gender, :email, :phone_number, :license ,:id_number

  has_many :bookings
  # has_many :instructors, through: :bookings
end
