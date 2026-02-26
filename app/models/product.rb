class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many_attached :images

  validates :title, :price, :stock, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :stock, numericality: { greater_than_or_equal_to: 0, only_integer: true }
  validates :slug, presence: true, uniqueness: true

  before_validation :set_slug, if: -> { title.present? && slug.blank? }

  def to_param
    slug
  end

  private

  def set_slug
    self.slug = title.to_s.parameterize
  end
end
