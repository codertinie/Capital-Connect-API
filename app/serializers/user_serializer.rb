class UserSerializer < ActiveModel::Serializer
  attributes :email, :username, :type, :first_name, :last_name, :gender, :birthday, :phone_number, :image_url, :description, :id, :id_number, :license, :password

  # has_many :bookings
end
