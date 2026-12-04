class FlightsSchedule < ApplicationRecord
  belongs_to :student, class_name: "User", foreign_key: "student_id", optional: true
  belongs_to :instructor, class_name: "User", foreign_key: "instructor_id", optional: true
end
