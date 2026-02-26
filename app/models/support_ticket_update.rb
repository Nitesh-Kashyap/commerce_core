class SupportTicketUpdate < ApplicationRecord
  belongs_to :support_ticket
  belongs_to :user

  validates :to_status, presence: true
  validates :comment, presence: true, length: { minimum: 3, maximum: 1000 }
end
