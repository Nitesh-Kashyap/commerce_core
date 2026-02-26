class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one :cart, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :addresses, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many :review_comments, dependent: :destroy
  has_many :support_tickets, dependent: :nullify
  has_many :support_ticket_updates, dependent: :destroy
  has_many :gift_cards, dependent: :destroy

  enum :role, { customer: 0, admin: 1 }
end
