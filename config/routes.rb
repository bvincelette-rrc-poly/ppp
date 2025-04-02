Rails.application.routes.draw do
  root "products#index"

  resources :products, only: [:index, :show] do
    post "add_to_cart", on: :member
  end

  resource :carts, only: [:show, :update] do
    post "checkout", on: :collection
  end

  get "about", to: "pages#about"
  get "home", to: "pages#home"
end
