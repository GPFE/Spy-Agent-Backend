class CreatePuzzles < ActiveRecord::Migration[8.0]
  def change
    create_table :puzzles do |t|
      t.string :image
      t.integer :character_id

      t.timestamps
    end
  end
end
