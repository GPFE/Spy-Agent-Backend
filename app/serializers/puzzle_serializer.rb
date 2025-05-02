class PuzzleSerializer < ActiveModel::Serializer
  attributes :id, :image, :characters
  has_many :characters
end
