class Address < ApplicationRecord
  belongs_to :user

  validates :line1, :city, :state, :pincode, :country, presence: true
end
