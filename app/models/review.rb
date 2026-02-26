class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product
  has_many :review_comments, dependent: :destroy

  validates :rating, inclusion: { in: 1..5 }
  validates :content, presence: true, length: { minimum: 5, maximum: 1000 }
  validates :user_id, uniqueness: { scope: :product_id, message: "has already reviewed this product" }
end
