class Card < ApplicationRecord
  has_many :colors

  validates :name, uniqueness: true

  def self.daily
    loop do
      res = HTTParty.get("https://api.scryfall.com/cards/random?q=is%3Afirstprinting")
      parsed = JSON.parse(res.to_s)
      if !parsed["type_line"].downcase.include?("basic")
        set_details = HTTParty.get(parsed["set_uri"])
        parsed_set = JSON.parse(set_details.to_s)
        card = self.new
        card.name = parsed["name"]
        card.mana = parsed["cmc"]
        card.rarity = parsed["rarity"]
        card.type_line = parsed["type_line"]
        card.set = parsed["set_name"]
        card.set_image = parsed_set["icon_svg_uri"]
        card.card_image = parsed["image_uris"]["png"]
        card.released_at = parsed["released_at"]
        parsed["colors"].each do |color|
          Color.create(color: color, card: card)
        end
        card.save
        break
      end
    end
  end
end
