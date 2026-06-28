# frozen_string_literal: true

module JwtAuthEngine
  # Concern that converts unhandled exceptions to structured JSON responses.
  module Rescuable
    extend ActiveSupport::Concern

    included do
      rescue_from StandardError, with: :render_unhandled_exception
    end

    private

    def render_unhandled_exception(exception)
      render_internal_server_error(
        errors: {
          message: exception.message,
          backtrace: Array(exception.backtrace).first(10)
        }
      )
    end
  end
end
