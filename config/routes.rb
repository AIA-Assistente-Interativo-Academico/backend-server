Rails.application.routes.draw do
  post '/auth/login',    to: 'auth#login'
  post '/auth/register', to: 'auth#register'
end