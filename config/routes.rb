Rails.application.routes.draw do
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "my_reservations", to: "reservations#index", as: "my_reservations" 
  resources :reservations, only: [:index, :new, :create]

  # Defines the root path route ("/")
  root "home#index"

  resources :users, only: [:new, :create, :destroy]

  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy', as: :logout
  
  resource :shopping_cart, only: [:show] do
    post "add_item", on: :collection
    delete "remove_item", on: :collection
    delete "clear", on: :collection
  end
end