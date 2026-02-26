class ReviewCommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    review = Review.find(params[:review_id])
    comment = review.review_comments.new(comment_params.merge(user: current_user))

    if comment.save
      redirect_to product_path(review.product), notice: "Comment added"
    else
      redirect_to product_path(review.product), alert: comment.errors.full_messages.to_sentence
    end
  end

  def destroy
    comment = current_user.admin? ? ReviewComment.find(params[:id]) : current_user.review_comments.find(params[:id])
    product = comment.review.product
    comment.destroy

    redirect_to product_path(product), notice: "Comment removed"
  end

  private

  def comment_params
    params.require(:review_comment).permit(:content)
  end
end
