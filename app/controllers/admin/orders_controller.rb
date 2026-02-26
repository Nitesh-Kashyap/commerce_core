class Admin::OrdersController < Admin::BaseController
  before_action :set_order, only: [:show, :update_status]

  def index
    @orders = Order.includes(:user).order(created_at: :desc)
  end

  def show; end

  def update_status
    next_status = params[:status]

    Order.transaction do
      @order.update!(status: next_status)

      if should_refund_gift_card?(next_status)
        @order.gift_card.restore_amount!(@order.gift_card_discount)
        @order.update!(gift_card_refunded: true)
      end
    end

    redirect_to admin_order_path(@order), notice: "Order status updated"
  rescue ActiveRecord::RecordInvalid => e
    redirect_to admin_order_path(@order), alert: e.record.errors.full_messages.to_sentence
  end

  private

  def set_order
    @order = Order.includes(order_items: :product).find(params[:id])
  end

  def should_refund_gift_card?(next_status)
    next_status.to_s == "cancelled" &&
      @order.gift_card.present? &&
      @order.gift_card_discount.to_d.positive? &&
      !@order.gift_card_refunded?
  end
end
