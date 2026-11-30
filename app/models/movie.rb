class Movie < ApplicationRecord
  has_many :rentals, dependent: :restrict_with_error

  validates :title, presence: true

  # Um filme está alugado enquanto houver locação sem devolução.
  def rented?
    rentals.where(returned_at: nil).exists?
  end
end