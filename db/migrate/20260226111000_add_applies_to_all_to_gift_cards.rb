class AddAppliesToAllToGiftCards < ActiveRecord::Migration[8.0]
  def change
    add_column :gift_cards, :applies_to_all, :boolean, default: false, null: false
    change_column_null :gift_cards, :user_id, true
    add_index :gift_cards, :applies_to_all
  end
end
