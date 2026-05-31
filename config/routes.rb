Rails.application.routes.draw do
  post "/auth/login",    to: "auth#login"
  post "/auth/register", to: "auth#register"

  resources :subjects do
    resources :attendances, only: [ :index, :create, :update, :destroy ]
  end

  resources :certificates, only: %i[index show create update destroy]
  resources :appointments

  # Simulador avulso — deve vir antes de :grades para não conflitar com /:subject_id
  post "/grades/simulate", to: "grades#simulate"

  # Painel e detalhe de notas por disciplina
  resources :grades, only: %i[index show], param: :subject_id
end
