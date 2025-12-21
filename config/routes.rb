Rails.application.routes.draw do
  resources :conversations do
    resources :messages, only: :create
  end
  root "conversations#index"
end
