Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#index"

  resources :books do
    member do
      post :restock
    end
  end

  resources :customers
  resources :orders, only: [:index, :show]

  get "checkout" => "checkout#new", as: :new_checkout
  post "checkout" => "checkout#create", as: :checkout

  namespace :api do
    resources :books, only: [:index, :show, :create, :update, :destroy] do
      member do
        post :restock
      end
    end
    resources :customers, only: [:index, :show, :create, :update, :destroy]
    resources :orders, only: [:index, :show, :create]
  end
end
