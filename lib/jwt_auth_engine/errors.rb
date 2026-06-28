# frozen_string_literal: true

module JwtAuthEngine
  class Error < StandardError; end

  class AuthModelNotFound < Error; end
  class InvalidAuthModel < Error; end

  class InvalidToken < Error; end
  class TokenExpired < Error; end
  class InvalidTokenType < Error; end

  class MissingSecretKey < Error; end
end
