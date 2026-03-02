class AddReminderToEvents < ActiveRecord::Migration[8.0]
  def change
    add_column :events, :reminder, :datetime
  end
end
