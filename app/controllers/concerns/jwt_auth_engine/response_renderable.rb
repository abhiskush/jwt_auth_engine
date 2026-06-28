# frozen_string_literal: true

module JwtAuthEngine
  # Concern with shared JSON response helpers for engine controllers.
  module ResponseRenderable
    def render_success(**data)
      render json: { success: true, data: data.except(:status) },
             status: data[:status] || :ok
    end

    def render_unauthorized(message = 'Unauthorized')
      render_error(errors: message, status: :unauthorized)
    end

    def render_validation_error(errors:)
      render_error(errors: errors, status: :unprocessable_entity)
    end

    def render_internal_server_error(errors:)
      render_error(errors: errors, status: :internal_server_error)
    end

    private

    def render_error(errors:, status:)
      render json: { success: false, errors: errors }, status: status
    end
  end
end
