# frozen_string_literal: true

module JwtAuthEngine
  # Login and logout endpoints for session token lifecycle.
  class SessionsController < ApplicationController
    include Serializable
    include Tokenizable

    skip_before_action :authenticate_auth_model!, only: %i[login]

    # ── POST /login ──────────────────────────────────────────────────────────
    def login
      result = LoginService.new(login_params: login_params).call

      return render_unauthorized(result[:error]) unless result[:success]

      auth_model_instance = result[JwtAuthEngine.auth_model_name]

      render_success(
        message: 'Login successful.',
        JwtAuthEngine.auth_model_name => serialize_auth_model_instance(auth_model_instance),
        **issue_tokens(auth_model_instance)
      )
    end

    # ── DELETE /logout ─────────────────────────────────────────────────────────
    # Stateless logout: the client should discard tokens.
    def logout
      render_success(status: :no_content)
    end

    private

    def login_params
      params.permit(
        JwtAuthEngine.identifier_field,
        JwtAuthEngine.password_field
      )
    end
  end
end
