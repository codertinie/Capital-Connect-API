class FlightsScheduleSerializer < ActiveModel::Serializer
  attributes :id, :aircraft, :date, :start_time, :stop_time, :destination, :duration

  belongs_to :student
  belongs_to :instructor
end
