class ChangeTypeSubtypeToTypeLine < ActiveRecord::Migration[8.0]
  def change
    remove_column :cards, :card_type, :string
    remove_column :cards, :card_subtype, :string
    add_column :cards, :type_line, :string
  end
end
