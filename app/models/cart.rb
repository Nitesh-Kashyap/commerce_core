class Cart < ApplicationRecord
  belongs_to :user, optional: true
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  def subtotal
    cart_items.includes(:product).sum { |item| item.total_price }
  end

  def items_count
    cart_items.sum(:quantity)
  end
end
