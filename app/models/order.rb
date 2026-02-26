class Order < ApplicationRecord
  belongs_to :user
  belongs_to :gift_card, optional: true
  has_many :order_items, dependent: :destroy

  enum :status, { pending: 0, confirmed: 1, cancelled: 2 }

  validates :total_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :gift_card_discount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def recalculate_total!
    update!(total_amount: order_items.sum("price * quantity"))
  end
end
