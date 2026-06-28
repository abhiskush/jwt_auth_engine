# frozen_string_literal: true

module JwtAuthEngine
  # Controller concern for extracting and validating bearer access tokens.
  module Authenticatable
    extend ActiveSupport::Concern

    included do
      attr_accessor :current_auth_model_instance
    end

    private

    def authenticate_auth_model!
      token = bearer_token
      return render_unauthorized('Authorization header missing or malformed') unless token

      assign_current_auth_model(token)
    rescue StandardError => e
      handle_authentication_error(e)
    end

    def assign_current_auth_model(token)
      payload = TokenService.decode_access(token)
      payload_key = JwtAuthEngine.auth_model_token_payload_key
      model_id = payload[payload_key]
      self.current_auth_model_instance = JwtAuthEngine.auth_model_class.find(model_id)
    end

    def handle_authentication_error(error)
      message = authentication_error_message(error)
      return render_unauthorized(message) if message

      raise error
    end

    def authentication_error_message(error)
      return 'Access token has expired' if error.is_a?(JwtAuthEngine::TokenExpired)
      return error.message if error.is_a?(JwtAuthEngine::InvalidToken)
      return 'Access token expected' if error.is_a?(JwtAuthEngine::InvalidTokenType)

      "#{JwtAuthEngine.auth_model_name.to_s.humanize} not found" if error.is_a?(ActiveRecord::RecordNotFound)
    end

    def bearer_token
      header = request.headers['Authorization']
      return nil unless header&.start_with?('Bearer ')

      header.split(' ', 2).last.presence
    end
  end
end
