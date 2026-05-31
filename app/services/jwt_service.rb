require "jwt"

class JwtService
  SECRET_KEY = ENV["SECRET_KEY_BASE"]
  ALGORITHM  = "HS256"
  EXPIRATION = 24.hours.from_now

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
