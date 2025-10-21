Rails.application.routes.draw do
  get "home/index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Reservations
  get "my_reservations", to: "reservations#index", as: "my_reservations"
  get "admin/reservations", to: "reservations#admin_index", as: "admin_reservations"

  resources :reservations, only: [:index, :new, :create, :edit, :update, :destroy] do
    resources :reviews, only: [:new, :create, :edit, :update, :destroy]
  end



  # Host login y registro
  resource :host_session, only: [:new, :create, :destroy], controller: "host_sessions"
  resources :hosts, only: [:new, :create]
  # Host profile
  resource :host_profile, only: [:show]
  # Usuarios y login de usuarios
  resources :users, only: [:new, :create, :destroy, :edit, :update]
  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy', as: :logout

  # Shopping Cart
  resource :shopping_cart, only: [:show] do
    post "add_item", on: :collection
    delete "remove_item", on: :collection
    delete "clear", on: :collection
  end

  # Favorites
  resources :favorites, only: [:index, :create, :destroy]

  # Root
  root "home#index"
end
