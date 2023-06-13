class FlightsSchedule < ApplicationRecord
  
  belongs_to :student, dependent: :destroy
  belongs_to :instructor, dependent: :destroy

  # def formatted_start_time
  #   start_time.strftime("%I:%M %p") if start_time
  # end

  # def formatted_stop_time
  #   stop_time.strftime("%I:%M %p") if stop_time
  # end

end
