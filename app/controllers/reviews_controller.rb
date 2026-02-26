class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_review, only: [:edit, :update, :destroy]
  before_action :authorize_review_owner!, only: [:edit, :update]

  def create
    product = Product.find_by!(slug: params[:product_id])
    unless purchased_product?(product)
      redirect_to product_path(product), alert: "You can review only products you purchased successfully"
      return
    end

    review = product.reviews.new(review_params.merge(user: current_user))

    if review.save
      redirect_to product_path(product), notice: "Review added"
    else
      redirect_to product_path(product), alert: review.errors.full_messages.to_sentence
    end
  end

  def edit
    @product = @review.product
  end

  def update
    if @review.update(review_params)
      redirect_to product_path(@review.product), notice: "Review updated"
    else
      @product = @review.product
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    review = current_user.admin? ? @review : current_user.reviews.find(params[:id])
    product = review.product
    review.destroy

    redirect_to product_path(product), notice: "Review removed"
  end

  private

  def set_review
    @review = Review.find(params[:id])
  end

  def authorize_review_owner!
    return if current_user == @review.user

    redirect_to product_path(@review.product), alert: "You can edit only your own review"
  end

  def purchased_product?(product)
    current_user.orders.confirmed
      .joins(:order_items)
      .where(order_items: { product_id: product.id })
      .exists?
  end

  def review_params
    params.require(:review).permit(:rating, :content)
  end
end
