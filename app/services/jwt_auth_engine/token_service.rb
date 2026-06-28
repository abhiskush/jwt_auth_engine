# frozen_string_literal: true

require 'jwt'

module JwtAuthEngine
  # Encodes and decodes JWT access/refresh tokens for the engine.
  class TokenService
    ACCESS_TYPE  = 'access'
    REFRESH_TYPE = 'refresh'
    ALGORITHM    = 'HS256'

    class << self
      # ── Encoding ─────────────────────────────────────────────────────────────

      # Encodes an access token with the given payload. Automatically adds exp and token_type.
      def encode_access(payload)
        exp = JwtAuthEngine.configuration.access_token_expiry.from_now.to_i
        encode(payload.merge(exp: exp, token_type: ACCESS_TYPE))
      end

      # Encodes a refresh token with the given payload. Automatically adds exp and token_type.
      def encode_refresh(payload)
        exp = JwtAuthEngine.configuration.refresh_token_expiry.from_now.to_i
        encode(payload.merge(exp: exp, token_type: REFRESH_TYPE))
      end

      # ── Decoding ─────────────────────────────────────────────────────────────

      # Decodes an access token. Raises on invalid/expired token.
      def decode_access(token)
        decode(token, expected_type: ACCESS_TYPE)
      end

      # Decodes a refresh token. Raises on invalid/expired token.
      def decode_refresh(token)
        decode(token, expected_type: REFRESH_TYPE)
      end

      # ── Private ──────────────────────────────────────────────────────────────

      private

      def encode(payload)
        JWT.encode(payload, secret, ALGORITHM)
      end

      def decode(token, expected_type:)
        decoded = JWT.decode(token, secret, true, { algorithm: ALGORITHM })
        payload = HashWithIndifferentAccess.new(decoded[0])

        validate_token_type!(payload, expected_type)

        payload
      rescue JWT::ExpiredSignature
        raise JwtAuthEngine::TokenExpired, 'Token has expired'
      rescue JWT::DecodeError => e
        raise JwtAuthEngine::InvalidToken, "Invalid token: #{e.message}"
      end

      def validate_token_type!(payload, expected_type)
        return if payload[:token_type] == expected_type

        raise JwtAuthEngine::InvalidTokenType,
              "Expected a #{expected_type} token but received #{payload[:token_type]}"
      end

      def secret
        JwtAuthEngine.configuration.jwt_secret_key
      end
    end
  end
end
