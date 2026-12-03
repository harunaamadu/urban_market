Rails.application.routes.draw do
  root "home#index"

  resources :products, only: [:index, :show]

  resource :cart, only: [:show] do
    post "add/:product_id", to: "cart#add",
      as: :add_item

    patch "update/:product_id", to: "cart#update",
      as: :update_item

    delete "remove/:product_id", to: "cart#remove",
      as: :remove_item
  end

  resource :checkout, only: [:new, :create]

  resources :orders, only: [:show]

  namespace :admin do
    root "dashboard#index"

    resources :products
  end
end