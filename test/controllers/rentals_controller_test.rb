require "test_helper"

class RentalsControllerTest < ActionDispatch::IntegrationTest
  test "lista locações" do
    get rentals_url
    assert_response :success
  end

  test "mostra formulário de nova locação" do
    get new_rental_url
    assert_response :success
  end

  test "registra locação de filme livre" do
    assert_difference("Rental.count") do
      post rentals_url, params: { rental: { customer_id: customers(:ana).id, movie_id: movies(:alien).id } }
    end
    assert_redirected_to rentals_url
  end

  test "não registra locação de filme já alugado" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))

    assert_no_difference("Rental.count") do
      post rentals_url, params: { rental: { customer_id: customers(:bruno).id, movie_id: movies(:alien).id } }
    end
    assert_response :unprocessable_content
    assert_match "já está alugado", response.body
  end

  test "devolve locação em aberto" do
    rental = Rental.create!(customer: customers(:ana), movie: movies(:alien))
    patch return_rental_url(rental)
    assert_redirected_to rentals_url
    assert rental.reload.returned?
  end

  test "não exclui filme nem cliente com histórico de locações" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))

    assert_no_difference([ "Movie.count", "Customer.count", "Rental.count" ]) do
      delete movie_url(movies(:alien))
      assert_redirected_to movies_url
      assert_equal "Não é possível excluir: há locações (histórico) vinculadas.", flash[:alert]

      delete customer_url(customers(:ana))
      assert_redirected_to customers_url
      assert_equal "Não é possível excluir: há locações (histórico) vinculadas.", flash[:alert]
    end
  end

  test "exclui filme sem locações" do
    assert_difference("Movie.count", -1) { delete movie_url(movies(:alien)) }
  end

  test "lista de filmes mostra disponível e alugado" do
    Rental.create!(customer: customers(:ana), movie: movies(:alien))
    get movies_url
    assert_match "Alugado", response.body
    assert_match "Disponível", response.body
  end
end