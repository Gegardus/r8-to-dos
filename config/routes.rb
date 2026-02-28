Rails.application.routes.draw do
  get "welcome/index"
  root "welcome#index"

  resources :users
  get "signup" => "users#new"

  resources :tasks

  resources :sessions, only: [ :new, :create, :destroy ]
  get "login" => "sessions#new"
  get "logout" => "sessions#destroy"
  get "sessions" => "sessions#new"
end
