# app/controllers/application_controller.rb
class ApplicationController < ActionController::API
  include ExceptionHandler

  before_action :authenticate_request!

  private

  def authenticate_request!
    header = request.headers['Authorization']
    token  = header&.split(' ')&.last  # espera "Bearer <token>"

    decoded = JwtService.decode(token)
    @current_user = User.find(decoded[:user_id])
  rescue ExceptionHandler::ExpiredToken
    render json: { error: 'Token expirado' }, status: :unauthorized
  rescue ExceptionHandler::InvalidToken, ActiveRecord::RecordNotFound
    render json: { error: 'Token inválido' }, status: :unauthorized
  end

  def current_user
    @current_user
  end
end