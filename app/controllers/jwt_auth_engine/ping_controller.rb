# frozen_string_literal: true

module JwtAuthEngine
  # Health check endpoints for public and authenticated connectivity.
  class PingController < ApplicationController
    skip_before_action :authenticate_auth_model!, only: %i[ping]

    # GET /ping
    # Public — no auth required
    def ping
      render_success(message: 'pong!')
    end

    # GET /authenticated_ping
    # Protected — valid Bearer access token required
    def authenticated_ping
      recipient = current_auth_model_instance.public_send(JwtAuthEngine.identifier_field)
      render_success(message: "pong! Hello #{recipient}, you are authenticated.")
    end
  end
end
