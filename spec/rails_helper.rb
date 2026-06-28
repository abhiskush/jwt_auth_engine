# frozen_string_literal: true

ENV['RAILS_ENV'] ||= 'test'

require_relative 'dummy/config/environment'

# Prevent database truncation if the environment is production
abort('The Rails environment is running in production mode!') if Rails.env.production?

require 'rspec/rails'
require 'database_cleaner/active_record'

# Load schema into in-memory SQLite
ActiveRecord::Schema.verbose = false
load File.expand_path('dummy/db/schema.rb', __dir__)

RSpec.configure do |config|
  config.use_transactional_fixtures = false
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  # DatabaseCleaner strategy
  config.before(:suite) do
    DatabaseCleaner.strategy = :transaction
    DatabaseCleaner.clean_with(:truncation)
  end

  config.around do |example|
    DatabaseCleaner.cleaning do
      example.run
    end
  end

  # Configure JwtAuthEngine for tests
  config.before do
    JwtAuthEngine.configure do |c|
      c.auth_model = 'User'
      c.identifier_field = :email
      c.password_field = :password
      c.jwt_secret_key = 'test-secret-key-for-jwt-auth-engine-specs'
      c.access_token_expiry = 8.hours
      c.refresh_token_expiry = 7.days
    end
    # Clear memoized class resolution
    JwtAuthEngine.instance_variable_set(:@resolved_auth_model_class, nil)
    JwtAuthEngine.instance_variable_set(:@resolved_auth_model_name, nil)
  end
end
