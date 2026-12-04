class AddIdentityDetailsToUsers < ActiveRecord::Migration[6.1]
  def change
    add_column :users, :id_number, :string
    add_column :users, :license, :string
  end
end
