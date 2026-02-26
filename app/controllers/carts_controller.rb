class CartsController < ApplicationController
  def show
    @cart = current_cart
    @gift_card = applied_gift_card
    @gift_card_discount = @gift_card ? @gift_card.available_discount_for_cart(@cart) : 0
    @final_total = @cart.subtotal - @gift_card_discount
  end
end
