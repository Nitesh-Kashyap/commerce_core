class AddGiftCardFieldsToOrders < ActiveRecord::Migration[8.0]
  def change
    add_reference :orders, :gift_card, foreign_key: true
    add_column :orders, :gift_card_discount, :decimal, precision: 10, scale: 2, default: 0, null: false
  end
end
