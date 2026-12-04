class AddFlightDetailsToBookingsAndSchedules < ActiveRecord::Migration[6.1]
  def change
    add_column :bookings, :destination, :string
    add_column :bookings, :duration, :string

    add_column :flights_schedules, :destination, :string
    add_column :flights_schedules, :duration, :string
    add_column :flights_schedules, :start_time, :time
    add_column :flights_schedules, :stop_time, :time
  end
end
