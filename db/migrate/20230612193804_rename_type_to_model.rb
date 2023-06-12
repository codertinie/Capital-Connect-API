class RenameTypeToModel < ActiveRecord::Migration[6.1]
  def change
    rename_column :fleets, :type, :model
  end
end
