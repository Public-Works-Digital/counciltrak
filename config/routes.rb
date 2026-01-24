Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  namespace :admin do
    resources :municipalities do
      resources :council_members
    end
    resources :users
    root "municipalities#index"
  end

  resources :municipalities, only: [ :index, :show ] do
    resources :council_members, only: [ :show ]
  end

  root "municipalities#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
