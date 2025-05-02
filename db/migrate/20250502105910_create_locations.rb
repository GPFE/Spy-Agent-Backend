class CreateLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :locations do |t|
      t.integer :x
      t.integer :y
      t.integer :character_id

      t.timestamps
    end
  end
end
