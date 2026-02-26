Rails.application.routes.draw do
  devise_for :users

  root "home#index"
  get "home/index"

  resources :products, only: [:index, :show] do
    resources :reviews, only: [:create]
  end
  resources :reviews, only: [] do
    resources :review_comments, only: [:create]
  end
  resources :reviews, only: [:edit, :update, :destroy]
  resources :review_comments, only: [:destroy]
  resources :categories, only: [:index, :show]

  resource :cart, only: [:show]
  resources :cart_items, only: [:create, :update, :destroy]

  resources :orders, only: [:new, :create, :show, :index]
  resources :addresses, only: [:create, :update]
  resources :newsletter_subscriptions, only: [:create]
  resources :support_tickets, only: [:new, :create, :index, :show]
  resources :gift_cards, only: [:index]
  resource :gift_card_redemption, only: [:create, :destroy]

  namespace :admin do
    root "dashboard#index"
    get "dashboard", to: "dashboard#index"
    resource :setting, only: [:edit, :update]

    resources :products
    resources :categories
    resources :orders, only: [:index, :show] do
      member do
        patch :update_status
      end
    end
    resources :gift_cards, only: [:index, :show, :new, :create, :edit, :update]
    resources :support_tickets, only: [:index, :show] do
      member do
        patch :update_status
      end
    end
    resources :newsletter_subscriptions, only: [:index]
    resources :users, only: [:index, :show]
  end
end
