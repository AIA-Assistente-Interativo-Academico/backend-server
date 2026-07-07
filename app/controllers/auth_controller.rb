class AuthController < ApplicationController
  skip_before_action :authenticate_request!

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = JwtService.encode({ user_id: user.id })
      render json: { token: token, user: { id: user.id, name: user.name } }, status: :ok
    else
      render json: { error: "Email ou senha inválidos" }, status: :unauthorized
    end
  end

  def register
    user = User.new(user_params)

    if user.save
      token = JwtService.encode({ user_id: user.id })
      render json: { token: token, user: { id: user.id, name: user.name } }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.permit(:name, :email, :password, :password_confirmation)
  end
end