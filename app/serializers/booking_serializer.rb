class BookingSerializer < ActiveModel::Serializer
  attributes :id, :date, :aircraft, :destinationtype, :duration

  belongs_to :student
  belongs_to :instructor
end
