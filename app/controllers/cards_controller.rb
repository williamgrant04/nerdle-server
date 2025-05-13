class CardsController < ApplicationController
  def compare
    @card_to_compare = card_params
    @card = Card.order(created_at: :desc).first
  end

  private

  def card_params
    params.require(:card).permit(:name, :mana, :rarity, :type_line, :set, :released_at, colors: [])
  end
end
