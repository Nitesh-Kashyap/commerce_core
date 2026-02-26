class ReviewComment < ApplicationRecord
  belongs_to :user
  belongs_to :review

  validates :content, presence: true, length: { minimum: 2, maximum: 500 }
end
