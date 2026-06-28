# frozen_string_literal: true

source 'https://rubygems.org'

# Specify your gem's dependencies in jwt_auth_engine.gemspec
gemspec

gem 'irb', '>= 1.4'
gem 'rake', '>= 13.0'

group :development, :test do
  gem 'appraisal', '~> 2.5'
  gem 'database_cleaner-active_record', '~> 2.1'
  gem 'rspec-rails', '~> 6.0'
  gem 'simplecov', '~> 0.22', require: false
  gem 'sqlite3', '~> 1.7'
end

group :development do
  gem 'rubocop', '~> 1.50', require: false
  gem 'rubocop-rspec', require: false
  gem 'ruby-lsp', require: false
end
