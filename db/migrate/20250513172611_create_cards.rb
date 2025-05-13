class CreateCards < ActiveRecord::Migration[8.0]
  def change
    create_table :cards do |t|
      t.string :name
      t.integer :mana
      t.string :rarity
      t.string :card_type
      t.string :card_subtype
      t.string :set
      t.date :released_at
      t.timestamps
    end
  end
end
