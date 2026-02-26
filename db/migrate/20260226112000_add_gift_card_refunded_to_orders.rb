class AddGiftCardRefundedToOrders < ActiveRecord::Migration[8.0]
  def change
    add_column :orders, :gift_card_refunded, :boolean, null: false, default: false
  end
end
