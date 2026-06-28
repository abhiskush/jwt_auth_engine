# frozen_string_literal: true

require 'active_support/core_ext/integer/time'

module JwtAuthEngine
  module Constants
    JWT_SECRET_CONFIG_KEY        = 'jwt_secret_key'

    DEFAULT_AUTH_MODEL           = 'User'
    DEFAULT_IDENTIFIER_FIELD     = :email
    DEFAULT_PASSWORD_FIELD       = :password

    DEFAULT_ACCESS_TOKEN_EXPIRY  = 8.hours
    DEFAULT_REFRESH_TOKEN_EXPIRY = 7.days
  end
end
