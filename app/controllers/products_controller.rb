class ProductsController < ApplicationController
  def index
    @categories = Category.order(:name)
    @selected_category = Category.find_by(slug: params[:category]) if params[:category].present?

    @products = Product.includes(:category).order(created_at: :desc)
    @products = @products.where(category: @selected_category) if @selected_category
  end

  def show
    @product = Product.includes(reviews: [:user, { review_comments: :user }]).find_by!(slug: params[:id])
    @reviews = @product.reviews.order(created_at: :desc)
    @review = Review.new
    @review_comment = ReviewComment.new
    @can_review = user_signed_in? && current_user.orders.confirmed
      .joins(:order_items)
      .where(order_items: { product_id: @product.id })
      .exists?
  end
end
