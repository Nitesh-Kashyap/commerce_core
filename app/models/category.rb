class Category < ApplicationRecord
  has_many :products, dependent: :destroy
  has_many :gift_card_categories, dependent: :destroy
  has_many :gift_cards, through: :gift_card_categories

  validates :name, presence: true
  validates :name, uniqueness: { case_sensitive: false }
  validates :slug, presence: true, uniqueness: true

  before_validation :set_slug, if: -> { name.present? && slug.blank? }

  def to_param
    slug
  end

  private

  def set_slug
    self.slug = name.to_s.parameterize
  end
end
