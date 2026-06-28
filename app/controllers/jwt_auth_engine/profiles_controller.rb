# frozen_string_literal: true

module JwtAuthEngine
  # Profile retrieval endpoint for the authenticated auth model.
  class ProfilesController < ApplicationController
    include Serializable

    # ── GET /me ───────────────────────────────────────────────────────────────
    def me
      render_success(
        JwtAuthEngine.auth_model_name => serialize_auth_model_instance(current_auth_model_instance)
      )
    end
  end
end
