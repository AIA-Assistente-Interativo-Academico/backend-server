class ApplicationController < ActionController::API
  include ExceptionHandler
 
  before_action :authenticate_request!
 
  private
 
  def authenticate_request!
    Rails.logger.debug "HEADER COMPLETO: #{request.headers['Authorization'].inspect}"
    header = request.headers["Authorization"]
    token  = header&.split(" ")&.last
    Rails.logger.debug "TOKEN EXTRAÍDO: #{token.inspect}"
 
    decoded = JwtService.decode(token)
 
    Rails.logger.debug "DECODED TOKEN: #{decoded}"
 
    @current_user = User.find(decoded[:user_id])
    Rails.logger.debug "CURRENT USER: #{@current_user.inspect}"
 
  rescue ExceptionHandler::ExpiredToken
    render json: { error: "Token expirado" }, status: :unauthorized
  rescue ExceptionHandler::InvalidToken, ActiveRecord::RecordNotFound => e  # ← fix: => e aqui
    Rails.logger.debug "JWT ERROR: #{e.class} - #{e.message}"
    render json: { error: "Token inválido" }, status: :unauthorized
  end
 
  def current_user
    @current_user
  end
end