class CreateBookings < ActiveRecord::Migration[6.1]
  def change
    create_table :bookings do |t|
      t.integer :student_id
      t.date :date
      t.string :aircraft
      t.integer :instructor_id

      t.timestamps
    end
  end
end
