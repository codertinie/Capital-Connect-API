class AddDurationToFlightsSchedule < ActiveRecord::Migration[6.1]
  def change
    add_column :flights_schedules, :duration, :string
  end
end
