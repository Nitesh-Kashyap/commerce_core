class GiftCard < ApplicationRecord
  belongs_to :user, optional: true
  has_many :gift_card_categories, dependent: :destroy
  has_many :categories, through: :gift_card_categories
  has_many :orders, dependent: :nullify

  enum :status, { active: 0, partially_used: 1, redeemed: 2, expired: 3 }

  validates :code, presence: true, uniqueness: true
  validates :initial_amount, :remaining_amount, numericality: { greater_than_or_equal_to: 0 }

  before_validation :normalize_code

  scope :usable, -> { where(status: [:active, :partially_used]) }

  def applicable_to_user?(candidate_user)
    user.nil? || user == candidate_user
  end

  def valid_now?
    (active? || partially_used?) && !expired_by_date?
  end

  def expired_by_date?
    expires_at.present? && expires_at < Time.current
  end

  def eligible_subtotal_for_cart(cart)
    items = cart.cart_items.includes(product: :category)
    if categories.any?
      items.select { |item| categories.include?(item.product.category) }.sum(&:total_price)
    else
      items.sum(&:total_price)
    end
  end

  def available_discount_for_cart(cart)
    [remaining_amount.to_d, eligible_subtotal_for_cart(cart).to_d].min
  end

  def mark_expired_if_needed!
    return unless expired_by_date?

    update!(status: :expired)
  end

  def apply_amount!(amount)
    discount = amount.to_d
    raise ArgumentError, "Amount must be positive" if discount <= 0

    new_remaining = remaining_amount.to_d - discount
    raise ArgumentError, "Insufficient gift card balance" if new_remaining < 0

    new_status = if new_remaining.zero?
                   :redeemed
                 else
                   :partially_used
                 end

    update!(remaining_amount: new_remaining, status: new_status)
  end

  def restore_amount!(amount)
    credit = amount.to_d
    raise ArgumentError, "Amount must be positive" if credit <= 0

    new_remaining = [remaining_amount.to_d + credit, initial_amount.to_d].min
    new_status = if expired_by_date?
                   :expired
                 elsif new_remaining.zero?
                   :redeemed
                 elsif new_remaining < initial_amount.to_d
                   :partially_used
                 else
                   :active
                 end

    update!(remaining_amount: new_remaining, status: new_status)
  end

  private

  def normalize_code
    self.code = code.to_s.strip.upcase
  end
end
