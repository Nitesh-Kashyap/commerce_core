class GiftCardRedemptionsController < ApplicationController
  before_action :authenticate_user!

  def create
    code = params[:code].to_s.strip.upcase
    gift_card = GiftCard.where(code: code).find_by("user_id = ? OR user_id IS NULL", current_user.id)

    if gift_card.nil?
      redirect_to cart_path, alert: "Invalid gift card code"
      return
    end

    gift_card.mark_expired_if_needed!
    unless gift_card.valid_now?
      redirect_to cart_path, alert: "Gift card is not active"
      return
    end

    discount = gift_card.available_discount_for_cart(current_cart)
    if discount <= 0
      redirect_to cart_path, alert: "Gift card is not applicable to products in your cart"
      return
    end

    session[:applied_gift_card_id] = gift_card.id
    redirect_to cart_path, notice: "Gift card applied"
  end

  def destroy
    clear_applied_gift_card!
    redirect_to cart_path, notice: "Gift card removed"
  end
end
