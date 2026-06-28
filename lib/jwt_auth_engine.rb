# frozen_string_literal: true

require_relative 'jwt_auth_engine/version'
require_relative 'jwt_auth_engine/engine'
require_relative 'jwt_auth_engine/errors'
require_relative 'jwt_auth_engine/constants'
require_relative 'jwt_auth_engine/configuration'

# Public configuration and model-resolution API for the auth engine.
module JwtAuthEngine
  class << self
    def configuration
      @configuration ||= Configuration.new
    end

    def configure
      yield(configuration)
    end

    def auth_model_class
      configured_auth_model = configuration.auth_model.to_s
      return @resolved_auth_model_class if cached_auth_model_class?(configured_auth_model)

      resolve_and_cache_auth_model(configured_auth_model)
    end

    def auth_model_name
      auth_model_class.name.underscore.to_sym
    end

    def identifier_field
      configuration.identifier_field.to_sym
    end

    def password_field
      configuration.password_field.to_sym
    end

    def password_digest_field
      :"#{password_field}_digest"
    end

    def current_password_field
      :"current_#{password_field}"
    end

    def new_password_field
      :"new_#{password_field}"
    end

    def auth_model_token_payload_key
      :"#{auth_model_name}_#{auth_model_class.primary_key}"
    end

    private

    def cached_auth_model_class?(configured_auth_model)
      defined?(@resolved_auth_model_class) && @resolved_auth_model_name == configured_auth_model
    end

    def resolve_and_cache_auth_model(configured_auth_model)
      klass = configured_auth_model.constantize
      ensure_valid_auth_model!(klass)

      @resolved_auth_model_name = configured_auth_model
      @resolved_auth_model_class = klass
    rescue NameError
      raise AuthModelNotFound,
            "Configured auth_model '#{configuration.auth_model}' could not be constantized"
    end

    def ensure_valid_auth_model!(klass)
      return if klass < ActiveRecord::Base

      raise InvalidAuthModel,
            "Configured auth_model '#{configuration.auth_model}' must inherit from ActiveRecord::Base"
    end
  end
end
