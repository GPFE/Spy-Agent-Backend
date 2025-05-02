class RemoveCharacterIdFromPuzzles < ActiveRecord::Migration[8.0]
  def change
    remove_column :puzzles, :character_id, :integer
  end
end
