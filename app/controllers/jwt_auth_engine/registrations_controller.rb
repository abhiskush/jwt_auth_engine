# frozen_string_literal: true

module JwtAuthEngine
  # Signup endpoint for creating new auth model records.
  class RegistrationsController < ApplicationController
    include Serializable
    include Tokenizable

    skip_before_action :authenticate_auth_model!, only: %i[signup]

    # ── POST /signup ─────────────────────────────────────────────────────────
    def signup
      result = SignupService.new(signup_params: signup_params).call

      return render_validation_error(errors: result[:errors]) unless result[:success]

      auth_model_instance = result[JwtAuthEngine.auth_model_name]

      render_success(
        message: 'Signup successful.',
        JwtAuthEngine.auth_model_name => serialize_auth_model_instance(auth_model_instance),
        **issue_tokens(auth_model_instance),
        status: :created
      )
    end

    private

    def signup_params
      params.permit(JwtAuthEngine.identifier_field, JwtAuthEngine.password_field)
    end
  end
end
