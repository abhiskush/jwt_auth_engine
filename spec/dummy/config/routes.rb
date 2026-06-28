# frozen_string_literal: true

Rails.application.routes.draw do
  mount JwtAuthEngine::Engine, at: '/auth'
end
