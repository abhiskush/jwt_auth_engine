# frozen_string_literal: true

module JwtAuthEngine
  # Base API controller for all engine endpoints.
  class ApplicationController < ActionController::API
    include Authenticatable
    include ResponseRenderable
    include Rescuable

    before_action :ensure_jwt_secret_key!
    before_action :authenticate_auth_model!

    private

    def ensure_jwt_secret_key!
      JwtAuthEngine.configuration.jwt_secret_key
    rescue JwtAuthEngine::MissingSecretKey => e
      render_internal_server_error(errors: e.message)
    end
  end
end
