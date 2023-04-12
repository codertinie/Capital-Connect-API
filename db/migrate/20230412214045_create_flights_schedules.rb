class CreateFlightsSchedules < ActiveRecord::Migration[6.1]
  def change
    create_table :flights_schedules do |t|
      t.integer :student_id
      t.date :date
      t.time :time
      t.string :aircraft
      t.integer :instructor_id

      t.timestamps
    end
  end
end
