class RemoveAppliesToAllFromGiftCards < ActiveRecord::Migration[8.0]
  def up
    execute <<~SQL
      UPDATE gift_cards
      SET user_id = NULL
      WHERE applies_to_all = TRUE
    SQL

    remove_index :gift_cards, :applies_to_all if index_exists?(:gift_cards, :applies_to_all)
    remove_column :gift_cards, :applies_to_all, :boolean
  end

  def down
    add_column :gift_cards, :applies_to_all, :boolean, default: false, null: false
    add_index :gift_cards, :applies_to_all

    execute <<~SQL
      UPDATE gift_cards
      SET applies_to_all = TRUE
      WHERE user_id IS NULL
    SQL
  end
end
