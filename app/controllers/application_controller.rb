class ApplicationController < ActionController::Base
  before_action :set_cart

  helper_method :current_cart, :applied_gift_card

  private

  def set_cart
    return set_user_cart if user_signed_in?

    @current_cart = Cart.find_or_create_by(session_token: session_cart_token)
  end

  def set_user_cart
    @current_cart = current_user.cart || current_user.create_cart

    guest_token = session[:cart_token]
    return if guest_token.blank?

    guest_cart = Cart.find_by(session_token: guest_token)
    merge_guest_cart!(guest_cart) if guest_cart
    session.delete(:cart_token)
  end

  def merge_guest_cart!(guest_cart)
    guest_cart.cart_items.find_each do |guest_item|
      existing_item = @current_cart.cart_items.find_by(product_id: guest_item.product_id)
      if existing_item
        existing_item.update!(quantity: existing_item.quantity + guest_item.quantity)
      else
        guest_item.update!(cart: @current_cart)
      end
    end

    guest_cart.destroy!
  end

  def session_cart_token
    session[:cart_token] ||= SecureRandom.hex(10)
  end

  def current_cart
    @current_cart
  end

  def applied_gift_card
    return @applied_gift_card if defined?(@applied_gift_card)

    gift_card_id = session[:applied_gift_card_id]
    return @applied_gift_card = nil if gift_card_id.blank?

    card = GiftCard.find_by(id: gift_card_id)
    if card && user_signed_in? && card.applicable_to_user?(current_user)
      card.mark_expired_if_needed!
      @applied_gift_card = card.valid_now? ? card : nil
    else
      @applied_gift_card = nil
    end

    session.delete(:applied_gift_card_id) unless @applied_gift_card
    @applied_gift_card
  end

  def clear_applied_gift_card!
    session.delete(:applied_gift_card_id)
    remove_instance_variable(:@applied_gift_card) if defined?(@applied_gift_card)
  end

  def require_admin!
    redirect_to root_path, alert: "Access denied" unless current_user&.admin?
  end
end
