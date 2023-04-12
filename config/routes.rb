Rails.application.routes.draw do
  resources :users
  resources :students
  resources :instructors
  resources :admins
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html

  post "/login", to: "sessions#create"
  get "/auth", to: "sessions#show"
end
