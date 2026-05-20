Rails.application.routes.draw do
  post "/auth/login",    to: "auth#login"
  post "/auth/register", to: "auth#register"

  resources :subjects do
    resources :attendances, only: [ :index, :create, :update, :destroy ]
  end

  resources :appointments
end
