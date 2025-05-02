class CreateCharacters < ActiveRecord::Migration[8.0]
  def change
    create_table :characters do |t|
      t.string :name
      t.string :image
      t.integer :puzzle_id

      t.timestamps
    end
  end
end
