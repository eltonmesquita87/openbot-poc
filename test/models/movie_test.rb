require "test_helper"

class MovieTest < ActiveSupport::TestCase
  test "título é obrigatório" do
    movie = Movie.new(title: "")
    assert_not movie.valid?
    assert_includes movie.errors[:title], "é obrigatório"
  end

  test "filme com título é válido" do
    assert Movie.new(title: "Blade Runner").valid?
  end

  test "filme sem locação em aberto não está alugado" do
    assert_not movies(:matrix).rented?
    assert_not movies(:alien).rented?
  end

  test "filme com locação em aberto está alugado" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))
    assert movies(:alien).rented?
  end
end