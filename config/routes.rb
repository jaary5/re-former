Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "users#index"

  #==================7-RESTful routes under CRUD=====================
  # Root or, Index
  # get "/users",          to: "users#index"

  # C - Create
  # get "/users/new",      to: "users#new"
  # post "/users",         to: "users#create"

  # R - Read
  # get  "/users/:id",     to: "users#show"

  # U - Update
  # get "/users/:id/edit", to: "users#edit"
  # put "/users/:id",      to: "users#update"

  # D - Delete/destroy
  # delete "/users/:id",   to: "users#destroy"
  #==================================================================

  ## Above 7-RESTful declarations can be written in one-line with "resources"
  # resources :users
  resources :users, only: [ :new, :create, :edit, :update ]
end
