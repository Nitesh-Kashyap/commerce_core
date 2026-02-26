class SupportTicket < ApplicationRecord
  belongs_to :user, optional: true
  has_many :support_ticket_updates, dependent: :destroy

  enum :status, { open: 0, in_progress: 1, closed: 2 }

  validates :name, :email, :subject, :message, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
end
