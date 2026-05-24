Rails.application.routes.draw do
  post "/auth/login",    to: "auth#login"
  post "/auth/register", to: "auth#register"

  resources :subjects do
    resources :attendances, only: [:index, :create, :update, :destroy]
  end

  resources :certificates, only: %i[index show create update destroy]
  resources :appointments
end