Rails.application.routes.draw do
  root "orders#index"

  resources :orders, only: %i[index update]
end
