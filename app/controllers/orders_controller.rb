class OrdersController < ApplicationController
  class InsufficientStockError < StandardError; end

  before_action :authenticate_user!

  def index
    @orders = current_user.orders.includes(order_items: :product).order(created_at: :desc)
  end

  def show
    @order = current_user.orders.includes(order_items: :product).find(params[:id])
  end

  def new
    if current_cart.cart_items.empty?
      redirect_to products_path, alert: "Your cart is empty"
      return
    end

    @cart = current_cart
    @gift_card = applied_gift_card
    @gift_card_discount = @gift_card ? @gift_card.available_discount_for_cart(@cart) : 0
    @final_total = @cart.subtotal - @gift_card_discount
    @address = current_user.addresses.order(created_at: :desc).first || current_user.addresses.new
  end

  def create
    if current_cart.cart_items.empty?
      redirect_to products_path, alert: "Your cart is empty"
      return
    end

    current_cart.cart_items.includes(:product).each do |item|
      if item.quantity > item.product.stock
        raise InsufficientStockError, "Insufficient stock for #{item.product.title}"
      end
    end

    order = nil
    gift_card = applied_gift_card
    gift_card_discount = gift_card ? gift_card.available_discount_for_cart(current_cart) : 0
    ActiveRecord::Base.transaction do
      address = current_user.addresses.order(created_at: :desc).first_or_initialize
      address.update!(address_params)

      order = current_user.orders.create!(
        status: :pending,
        total_amount: current_cart.subtotal - gift_card_discount,
        gift_card: gift_card,
        gift_card_discount: gift_card_discount
      )
      current_cart.cart_items.includes(:product).find_each do |item|
        order.order_items.create!(
          product: item.product,
          quantity: item.quantity,
          price: item.product.price
        )

        item.product.update!(stock: item.product.stock - item.quantity)
      end

      gift_card.apply_amount!(gift_card_discount) if gift_card && gift_card_discount.positive?
      current_cart.cart_items.destroy_all
    end

    clear_applied_gift_card!
    redirect_to order_path(order), notice: "Order placed successfully"
  rescue ActiveRecord::RecordInvalid => e
    @cart = current_cart
    @gift_card = applied_gift_card
    @gift_card_discount = @gift_card ? @gift_card.available_discount_for_cart(@cart) : 0
    @final_total = @cart.subtotal - @gift_card_discount
    @address = current_user.addresses.order(created_at: :desc).first || current_user.addresses.new
    flash.now[:alert] = e.record.errors.full_messages.to_sentence
    render :new, status: :unprocessable_entity
  rescue InsufficientStockError => e
    redirect_to cart_path, alert: e.message
  rescue StandardError => e
    redirect_to new_order_path, alert: e.message
  end

  private

  def address_params
    params.require(:address).permit(:line1, :city, :state, :pincode, :country)
  end
end
