class Character < ApplicationRecord
    belongs_to :puzzle, foreign_key: "puzzle_id"
    has_one :location, dependent: :destroy
end