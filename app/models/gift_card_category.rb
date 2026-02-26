class GiftCardCategory < ApplicationRecord
  belongs_to :gift_card
  belongs_to :category

  validates :category_id, uniqueness: { scope: :gift_card_id }
end
