class Rental < ApplicationRecord
  belongs_to :customer
  belongs_to :movie

  before_validation { self.rented_at ||= Time.current }

  validates :rented_at, presence: true
  validate :movie_must_be_available, if: -> { movie && returned_at.nil? }

  scope :open, -> { where(returned_at: nil) }

  def returned?
    returned_at.present?
  end

  def return!
    update!(returned_at: Time.current)
  end

  private

  def movie_must_be_available
    others = Rental.open.where(movie_id: movie_id)
    others = others.where.not(id: id) if persisted?
    errors.add(:base, "O filme \"#{movie.title}\" já está alugado e ainda não foi devolvido.") if others.exists?
  end
end