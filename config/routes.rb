Rails.application.routes.draw do
  resources :customers
  resources :movies
  resources :rentals, only: %i[ index new create ] do
    patch :return, on: :member
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "rentals#index"
end