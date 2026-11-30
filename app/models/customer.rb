class Customer < ApplicationRecord
  has_many :rentals, dependent: :restrict_with_error

  validates :name, presence: true
end