# frozen_string_literal: true

require_relative 'boot'

require 'logger'
require 'rails'
require 'active_model/railtie'
require 'active_record/railtie'
require 'action_controller/railtie'
require 'action_view/railtie'

Bundler.require(*Rails.groups)
require 'jwt_auth_engine'

module Dummy
  class Application < Rails::Application
    config.load_defaults [Rails::VERSION::MAJOR, Rails::VERSION::MINOR].join('.').to_f
    config.eager_load = false
    config.api_only = true
    config.root = File.expand_path('..', __dir__)
  end
end
