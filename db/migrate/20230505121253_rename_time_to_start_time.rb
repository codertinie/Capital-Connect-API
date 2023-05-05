class RenameTimeToStartTime < ActiveRecord::Migration[6.1]
  def change
    rename_column :flights_schedules, :time, :start_time
  end
end
