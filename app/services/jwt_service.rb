require 'jwt'

class JwtService
  SECRET_KEY = Rails.application.credentials.secret_key_base
  EXPIRATION = 24.hours.from_now

  def self.encode(payload)
    payload[:exp] = EXPIRATION.to_i
    JWT.encode(payload, SECRET_KEY, 'HS256')
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY, true, { algorithm: 'HS256' })
    HashWithIndifferentAccess.new(decoded.first)
  rescue JWT::ExpiredSignature
    raise ExceptionHandler::ExpiredToken
  rescue JWT::DecodeError
    raise ExceptionHandler::InvalidToken
  end
end