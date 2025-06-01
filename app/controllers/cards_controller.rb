class CardsController < ApplicationController
  def compare
    @card_to_compare = card_params
    @card = Card.order(created_at: :desc).first

    render json: {
      name: @card.name == @card_to_compare["name"],
      mana: mana_comparison,
      rarity: rarity_comparison,
      type: @card_to_compare["type_line"].split("—")[0]&.strip == @card.type_line.split("—")[0]&.strip,
      subtype: @card_to_compare["type_line"].split("—")[1]&.strip == @card.type_line.split("—")[1]&.strip,
      set: @card.set == @card_to_compare["set"],
      released_at: release_comparison,
      colors: {
        all: color_comparison[:colors],
        matching: color_comparison[:matching]
      }
    }, status: 200
  end

  def date
    @card = Card.order(created_at: :desc).first

    render json: {
      date: @card.created_at.to_date,
      day: Card.count
    }, status: 200
  end

  def lost
    @card = Card.order(created_at: :desc).first

    render json: {
      name: @card.name,
      cmc: @card.mana,
      rarity: @card.rarity,
      type_line: @card.type_line,
      set: @card.set,
      set_image: @card.set_image,
      card_image: @card.card_image,
      released_at: @card.released_at,
      colors: @card.colors.map(&:color)
    }, status: 200
  end

  private

  def rarity_comparison
    card_rarity = 1
    compare_rarity = 1

    case @card.rarity
    when "common" then card_rarity = 1
    when "uncommon" then card_rarity = 2
    when "rare" then card_rarity = 3
    when "mythic" then card_rarity = 4
    end

    case @card_to_compare["rarity"]
    when "common" then compare_rarity = 1
    when "uncommon" then compare_rarity = 2
    when "rare" then compare_rarity = 3
    when "mythic" then compare_rarity = 4
    end

    return "same" if card_rarity == compare_rarity
    return "higher" if card_rarity > compare_rarity
    "lower" if card_rarity < compare_rarity
  end

  def mana_comparison
    # hls means higher, lower, same
    hls = "same" if @card.mana == @card_to_compare["mana"]
    hls = "higher" if @card.mana > @card_to_compare["mana"]
    hls = "lower" if @card.mana < @card_to_compare["mana"]
    diff = @card.mana - @card_to_compare["mana"] <= 2 if hls == "higher"
    diff = @card_to_compare["mana"] - @card.mana <= 2 if hls == "lower"
    { hls: hls, diff: diff }
  end

  def release_comparison
    released = @card.released_at.to_date.year
    compare_released = @card_to_compare["released_at"].to_date.year

    return "higher" if released > compare_released
    return "lower" if released < compare_released
    "same" if released == compare_released
  end

  def color_comparison
    colors = []
    matching = []
    @card.colors.each do |card_color|
      colors << card_color.color
      @card_to_compare["colors"].each do |compare_color|
        matching << compare_color if card_color.color == compare_color
      end
    end

    { colors: @card_to_compare["colors"].sort == colors.sort, matching: matching }
  end

  def card_params
    params.require(:card).permit(:name, :mana, :rarity, :type_line, :set, :released_at, colors: [])
  end
end
