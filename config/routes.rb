Rails.application.routes.draw do
  get "home/index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Reservations
  get "my_reservations", to: "reservations#index", as: "my_reservations"
  resources :reservations, only: [:index, :new, :create, :edit, :update, :destroy]
  get "admin/reservations", to: "reservations#admin_index", as: "admin_reservations"

  # Host login y registro
  resources :host_sessions, only: [:new, :create, :destroy]
  resources :hosts, only: [:new, :create]

  # Usuarios y login de usuarios
  resources :users, only: [:new, :create, :destroy]
  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy', as: :logout
  
  resource :shopping_cart, only: [:show] do
    post "add_item", on: :collection
    delete "remove_item", on: :collection
    delete "clear", on: :collection

  # Root
  root "home#index"

  
  resource :shopping_cart, only: [:show] do
    post "add_item", on: :collection
    delete "remove_item", on: :collection
    delete "clear", on: :collection
  end
end