# frozen_string_literal: true

JwtAuthEngine::Engine.routes.draw do
  defaults format: :json do
    # ── Ping endpoints ──────────────────────────────────────────────────────
    controller :ping do
      # GET /ping - public health check endpoint
      get :ping

      # GET /authenticated_ping - protected endpoint requiring valid access token
      get :authenticated_ping
    end

    # ── Registration ─────────────────────────────────────────────────────────
    controller :registrations do
      # POST /signup - register a new account
      post :signup
    end

    # ── Sessions ─────────────────────────────────────────────────────────────
    controller :sessions do
      # POST /login - authenticate and receive tokens
      post :login

      # DELETE /logout - stateless logout (client should discard tokens)
      delete :logout
    end

    # ── Tokens ───────────────────────────────────────────────────────────────
    controller :tokens do
      # POST /refresh_token - exchange a valid refresh token for new tokens
      post :refresh_token
    end

    # ── Passwords ────────────────────────────────────────────────────────────
    controller :passwords do
      # POST /change_password - change password for authenticated auth_model
      post :change_password
    end

    # ── Profiles ─────────────────────────────────────────────────────────────
    controller :profiles do
      # GET /me - retrieve profile of authenticated auth_model
      get :me
    end
  end
end
