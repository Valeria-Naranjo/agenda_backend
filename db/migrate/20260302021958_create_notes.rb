class CreateNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :notes do |t|
      t.string :title
      t.text :content
      t.datetime :reminder
      t.string :user_id

      t.timestamps
    end
  end
end
