# frozen_string_literal: true

module JwtAuthEngine
  # Handles password rotation for authenticated users.
  class PasswordsController < ApplicationController
    # ── POST /change_password ─────────────────────────────────────────────────
    def change_password
      result = ChangePasswordService.new(
        auth_model_instance: current_auth_model_instance,
        change_password_params: change_password_params
      ).call

      return render_success(message: result[:message]) if result[:success]

      return render_unauthorized(result[:invalid]) if result[:invalid]

      render_validation_error(errors: result[:errors])
    end

    private

    def change_password_params
      params.permit(JwtAuthEngine.current_password_field, JwtAuthEngine.new_password_field)
    end
  end
end
