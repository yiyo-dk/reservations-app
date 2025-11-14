Rails.application.routes.draw do
  # ActionCable endpoint para WebSockets
  mount ActionCable.server => '/cable'
  
  get 'histories/index'
  get 'messages/create'
  get 'messages/_message_params'
  get 'chats/index'
  get 'chats/show'
  get 'chats/create'
  #history
  resources :histories, only: [:index]


  #CHAT 
  resources :chats, only: [:index, :show, :create] do
    resources :messages, only: [:create]
  end
  #INDEX
  get "home/index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Reservation host (redirige a perfil del host)
  get "host_reservations", to: redirect('/host_profile')
  get 'user_reservations', to: 'reservations#user_index', as: 'user_reservations'
  # Para usuarios (reagendar)
  patch 'reservations/:id/update_date', to: 'reservations#update_date', as: :update_date_reservation
  # Para hosts (actualizar cualquier atributo)
  patch 'reservations/:id', to: 'reservations#update', as: :reservation

  resources :reservations, only: [:index, :new, :create, :edit , :destroy] do
    post :reserve, on: :member
    get :reserve, on: :member
    post :reserve_shopping_cart, on: :collection
    patch 'confirm_reserve/:user_reservation_id', on: :member, to: 'reservations#confirm_reserve', as: :confirm_reserve
    patch 'cancel_reserve/:user_reservation_id', on: :member, to: 'reservations#cancel_reserve', as: :cancel_reserve
    get :detailed_info, on: :member
    delete :destroy_super_admin, on: :member
    resources :reviews, only: [:new, :create, :edit, :update, :destroy]
    
  end

  # Host login y registro
  resource :host_session, only: [:new, :create, :destroy], controller: "host_sessions"
  resources :hosts, only: [:new, :create, :destroy] do
    resources :review_hosts, only: [:new, :create]
  end
  # Host profile
  resource :host_profile, only: [:show, :edit, :update] do
    get 'super_admin_edit_host/:id', to: 'host_profiles#super_admin_edit', as: :super_admin_edit
    patch 'super_admin_update_host/:id', to: 'host_profiles#super_admin_update', as: :super_admin_update
  end
  # Usuarios y login de usuarios
  resources :users, only: [:new, :create, :destroy, :edit, :update] do
    member do
      get 'super_admin_edit', to: 'users#edit_super_admin', as: :super_admin_edit
      patch 'super_admin_update', to: 'users#update_super_admin', as: :super_admin_update
    end
  end
  resources :sessions, only: [:new, :create]
  delete 'logout', to: 'sessions#destroy', as: :logout

  # Shopping Cart
  resource :shopping_cart, only: [:show] do
    post "add_item", on: :collection
    delete "remove_item", on: :collection
    delete "clear", on: :collection
    #Compra y Confirmacion
    get "checkout", on: :collection
    post "confirmation", on: :collection
  end

  # Favorites
  resources :favorites, only: [:index, :create, :destroy]

  # SuperAdmin
  resource :super_admin_sessions, only: [:new, :create, :destroy]
  resources :super_admins, only: [:index]

  # Root
  root "home#index"
end
