Rails.application.routes.draw do
  get "home/index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Reservations
  get "my_reservations", to: "reservations#index", as: "my_reservations"
  resources :reservations, only: [:index, :new, :create, :edit, :update, :destroy]
  get "admin/reservations", to: "reservations#admin_index", as: "admin_reservations"

  # Host login y registro
  resource :host_session, only: [:new, :create, :destroy], controller: "host_sessions"
  resources :hosts, only: [:new, :create]
  # Host profile
  resource :host_profile, only: [:show]
  # Usuarios y login de usuarios
  resources :users, only: [:new, :create, :destroy]
  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy', as: :logout

  # Root
  root "home#index"
end
