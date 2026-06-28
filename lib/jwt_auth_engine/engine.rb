# frozen_string_literal: true

require 'rails/engine'

module JwtAuthEngine
  # Rails engine entrypoint and namespace isolation configuration.
  class Engine < ::Rails::Engine
    isolate_namespace JwtAuthEngine
  end
end
