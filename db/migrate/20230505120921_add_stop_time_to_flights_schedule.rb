class AddStopTimeToFlightsSchedule < ActiveRecord::Migration[6.1]
  def change
    add_column :flights_schedules, :stop_time, :time
  end
end
