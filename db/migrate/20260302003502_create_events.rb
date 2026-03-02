class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.datetime :date, null: false
      t.string :user_id, null: false

      t.timestamps
    end

    add_index :events, :user_id
  end
end