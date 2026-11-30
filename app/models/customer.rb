class Customer < ApplicationRecord
  has_many :rentals, dependent: :destroy

  validates :name, presence: true
end