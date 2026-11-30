class RentalsController < ApplicationController
  def index
    @rentals = Rental.includes(:customer, :movie).order(rented_at: :desc)
  end

  def new
    @rental = Rental.new
  end

  def create
    @rental = Rental.new(rental_params)

    if @rental.save
      redirect_to rentals_path, notice: "Locação registrada."
    else
      render :new, status: :unprocessable_content
    end
  end

  def return
    rental = Rental.find(params[:id])
    if rental.returned?
      redirect_to rentals_path, alert: "Esta locação já foi devolvida.", status: :see_other
    else
      rental.return!
      redirect_to rentals_path, notice: "Filme devolvido.", status: :see_other
    end
  end

  private

  def rental_params
    params.expect(rental: [ :customer_id, :movie_id ])
  end
end