class CreateFleets < ActiveRecord::Migration[6.1]
  def change
    create_table :fleets do |t|
      t.string :type
      t.string :registration

      t.timestamps
    end
  end
end
