class AddActiveDaysToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :active_days, :integer, default: 127, null: false
  end
end
