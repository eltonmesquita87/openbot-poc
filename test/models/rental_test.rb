require "test_helper"

class RentalTest < ActiveSupport::TestCase
  test "alugar filme livre funciona" do
    rental = Rental.new(customer: customers(:ana), movie: movies(:alien))
    assert rental.save
    assert_not_nil rental.rented_at
    assert_nil rental.returned_at
  end

  test "filme com locação anterior já devolvida pode ser alugado" do
    assert Rental.new(customer: customers(:bruno), movie: movies(:matrix)).save
  end

  test "alugar filme já alugado falha com mensagem em português" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))
    rental = Rental.new(customer: customers(:bruno), movie: movies(:alien))

    assert_not rental.save
    assert_includes rental.errors.full_messages,
                    "O filme \"Alien\" já está alugado e ainda não foi devolvido."
  end

  test "devolver e alugar de novo funciona" do
    first = Rental.create!(customer: customers(:ana), movie: movies(:alien))
    first.return!
    assert first.returned?

    assert Rental.new(customer: customers(:bruno), movie: movies(:alien)).save
  end

  test "devolver locação em aberto não é bloqueado pela própria regra" do
    rental = Rental.create!(customer: customers(:ana), movie: movies(:alien))
    assert rental.update(returned_at: Time.current)
  end

  test "banco impede duas locações em aberto do mesmo filme, mesmo sem validação" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))
    duplicada = Rental.new(customer: customers(:bruno), movie: movies(:alien), rented_at: Time.current)

    assert_raises(ActiveRecord::RecordNotUnique) { duplicada.save!(validate: false) }
  end

  test "cliente e filme são obrigatórios" do
    rental = Rental.new
    assert_not rental.valid?
    assert rental.errors[:customer].any?
    assert rental.errors[:movie].any?
  end
end