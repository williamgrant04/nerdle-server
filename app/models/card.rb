class Card < ApplicationRecord
  has_many :colors

  validates :name, uniqueness: true
end
