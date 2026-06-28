# frozen_string_literal: true

module JwtAuthEngine
  # Runtime configuration container for auth model and token settings.
  class Configuration
    def initialize
      @jwt_secret_key = nil
      @auth_model = nil
      @identifier_field = nil
      @password_field = nil
      @access_token_expiry = nil
      @refresh_token_expiry = nil
    end

    attr_writer :jwt_secret_key,
                :auth_model,
                :identifier_field,
                :password_field,
                :access_token_expiry,
                :refresh_token_expiry

    def jwt_secret_key
      @jwt_secret_key.presence || (
        raise MissingSecretKey,
              'Missing JWT secret key. ' \
              "Set `config.#{JwtAuthEngine::Constants::JWT_SECRET_CONFIG_KEY}` in your initializer."
      )
    end

    def auth_model
      @auth_model.presence || Constants::DEFAULT_AUTH_MODEL
    end

    def identifier_field
      @identifier_field.presence || Constants::DEFAULT_IDENTIFIER_FIELD
    end

    def password_field
      @password_field.presence || Constants::DEFAULT_PASSWORD_FIELD
    end

    def access_token_expiry
      @access_token_expiry.presence || Constants::DEFAULT_ACCESS_TOKEN_EXPIRY
    end

    def refresh_token_expiry
      @refresh_token_expiry.presence || Constants::DEFAULT_REFRESH_TOKEN_EXPIRY
    end
  end
end
