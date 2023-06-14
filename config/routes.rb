Rails.application.routes.draw do
  resources :fleets
  resources :airports
  resources :flights_schedules
  resources :bookings
  resources :users
  resources :students
  resources :instructors
  resources :admins
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html

  post "/login", to: "auth#create"
  # route for updating the password
  patch '/update_password', to: 'users#update_password'
end
