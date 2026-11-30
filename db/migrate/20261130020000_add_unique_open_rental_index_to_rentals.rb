class AddUniqueOpenRentalIndexToRentals < ActiveRecord::Migration[8.1]
  def change
    # No máximo uma locação em aberto (sem devolução) por filme, garantido no banco.
    add_index :rentals, :movie_id, unique: true, where: "returned_at IS NULL",
              name: "index_rentals_on_movie_id_when_open"
  end
end