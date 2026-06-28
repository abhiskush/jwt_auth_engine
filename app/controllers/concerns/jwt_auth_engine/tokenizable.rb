# frozen_string_literal: true

module JwtAuthEngine
  # Concern that builds token payloads and issues access/refresh token pairs.
  module Tokenizable
    extend ActiveSupport::Concern

    private

    def issue_tokens(auth_model_instance)
      payload = {
        JwtAuthEngine.auth_model_token_payload_key => auth_model_instance.id,
        JwtAuthEngine.identifier_field => auth_model_instance.public_send(JwtAuthEngine.identifier_field)
      }

      {
        access_token: TokenService.encode_access(payload),
        refresh_token: TokenService.encode_refresh(payload)
      }
    end
  end
end
