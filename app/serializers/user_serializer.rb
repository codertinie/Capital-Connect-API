class UserSerializer < ActiveModel::Serializer
  attributes :email, :username, :type
end
