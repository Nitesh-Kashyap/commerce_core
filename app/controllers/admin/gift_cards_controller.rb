class Admin::GiftCardsController < Admin::BaseController
  before_action :set_gift_card, only: [:show, :edit, :update]

  def index
    @gift_cards = GiftCard.includes(:user, :categories).order(created_at: :desc)
  end

  def show; end

  def new
    @gift_card = GiftCard.new
  end

  def create
    @gift_card = GiftCard.new(gift_card_params)
    @gift_card.code = @gift_card.code.presence || SecureRandom.alphanumeric(10).upcase
    @gift_card.remaining_amount = @gift_card.initial_amount
    normalize_applicability!

    if @gift_card.save
      redirect_to admin_gift_card_path(@gift_card), notice: "Gift card created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    @gift_card.assign_attributes(gift_card_params)
    normalize_applicability!

    if @gift_card.save
      redirect_to admin_gift_card_path(@gift_card), notice: "Gift card updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_gift_card
    @gift_card = GiftCard.find(params[:id])
  end

  def gift_card_params
    params.require(:gift_card).permit(:user_id, :code, :initial_amount, :status, :expires_at, :note, category_ids: [])
  end

  def normalize_applicability!
    @gift_card.user_id = nil if params[:gift_card][:user_id].blank?

    if params[:applicability_mode] == "all_products"
      @gift_card.category_ids = []
    end
  end
end
