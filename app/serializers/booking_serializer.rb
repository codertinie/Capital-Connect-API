class BookingSerializer < ActiveModel::Serializer
  attributes :id, :date, :aircraft

  belongs_to :student
  belongs_to :instructor
end
