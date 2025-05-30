class Card < ApplicationRecord
  has_many :colors

  validates :name, uniqueness: true

  def self.daily
    res = HTTParty.get("https://api.scryfall.com/cards/random")
    parsed = JSON.parse(res.to_s)
    card = self.new
    card.name = parsed["name"]
    card.mana = parsed["cmc"]
    card.rarity = parsed["rarity"]
    card.card_type = parsed["type_line"].split("—")[0].strip
    card.card_subtype = parsed["type_line"].split("—")[1].strip
    card.set = parsed["set_name"]
    card.released_at = parsed["released_at"]
    parsed["colors"].each do |color|
      Color.create(color: color, card: card)
    end
    card.save
  end
end
