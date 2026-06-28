# frozen_string_literal: true

module JwtAuthEngine
  # Endpoint for exchanging refresh tokens for a new token pair.
  class TokensController < ApplicationController
    include Tokenizable

    skip_before_action :authenticate_auth_model!, only: %i[refresh_token]

    # ── POST /refresh_token ───────────────────────────────────────────────────
    # Verifies refresh JWT and re-issues a new token pair.
    def refresh_token
      result = RefreshTokenService.new(refresh_token: bearer_token).call
      return render_unauthorized(result[:error]) unless result[:success]

      auth_model_instance = result[JwtAuthEngine.auth_model_name]

      render_success(**issue_tokens(auth_model_instance))
    end
  end
end
