class CreateUsers < ActiveRecord::Migration[6.1]
  def change
    create_table :users do |t|
      t.string :first_name
      t.string :last_name
      t.date :birthday
      t.string :gender
      t.string :email
      t.string :phone_number
      t.string :image_url
      t.text :description
      t.string :type # This column is used to store the user's type (admin, instructor, or student)

      t.timestamps
    end
  end
end
