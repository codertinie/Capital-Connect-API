class AddDestinationtypeToBookings < ActiveRecord::Migration[6.1]
  def change
    add_column :bookings, :destinationtype, :string
  end
end
