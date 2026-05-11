module ExceptionHandler
  class AuthenticationError < StandardError; end
  class InvalidToken < StandardError; end
  class ExpiredToken < StandardError; end
end