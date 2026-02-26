class GiftCardsController < ApplicationController
  before_action :authenticate_user!

  def index
    @gift_cards = GiftCard.where(user_id: current_user.id).or(GiftCard.where(user_id: nil))
      .includes(:categories).order(created_at: :desc)
  end
end
