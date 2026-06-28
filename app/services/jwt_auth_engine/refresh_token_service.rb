# frozen_string_literal: true

module JwtAuthEngine
  # Validates refresh tokens and resolves the associated auth model.
  class RefreshTokenService < BaseService
    attr_reader :refresh_token

    def initialize(refresh_token:)
      @refresh_token = refresh_token
      super()
    end

    def call
      return failure(error: 'refresh_token is required.') if refresh_token.blank?

      success(JwtAuthEngine.auth_model_name => auth_model_instance_from_token)
    rescue JwtAuthEngine::TokenExpired
      failure(error: 'Refresh token has expired.')
    rescue JwtAuthEngine::InvalidToken
      failure(error: 'Invalid refresh token.')
    rescue JwtAuthEngine::InvalidTokenType
      failure(error: 'Refresh token expected')
    rescue ActiveRecord::RecordNotFound
      failure(error: "#{JwtAuthEngine.auth_model_name.to_s.humanize} not found.")
    end

    private

    def auth_model_instance_from_token
      payload = TokenService.decode_refresh(refresh_token)
      auth_model_id = payload[JwtAuthEngine.auth_model_token_payload_key]
      JwtAuthEngine.auth_model_class.find(auth_model_id)
    end
  end
end
