class Admin::DashboardController < Admin::BaseController
  def index
    @product_count = Product.count
    @category_count = Category.count
    @user_count = User.count
    @order_count = Order.count
    @gift_card_count = GiftCard.count
    @support_ticket_count = SupportTicket.count
    @recent_orders = Order.includes(:user).order(created_at: :desc).limit(10)
  end
end
