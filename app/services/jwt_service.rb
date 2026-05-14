require "jwt"
 
class JwtService
  SECRET_KEY = Rails.application.secret_key_base 
  ALGORITHM  = "HS256"
 
  def self.encode(payload)
    JWT.encode(payload, SECRET_KEY, ALGORITHM) 
  end
 
  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY, true, algorithm: ALGORITHM)
    decoded[0].with_indifferent_access  
  rescue JWT::ExpiredSignature => e
    raise ExceptionHandler::ExpiredToken, e.message
  rescue JWT::DecodeError => e
    raise ExceptionHandler::InvalidToken, e.message
  end
end