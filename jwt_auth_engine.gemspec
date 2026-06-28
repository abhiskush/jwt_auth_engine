# frozen_string_literal: true

require_relative 'lib/jwt_auth_engine/version'

Gem::Specification.new do |spec|
  spec.name = 'jwt_auth_engine'
  spec.version = JwtAuthEngine::VERSION
  spec.authors = ['Abhishek Kushwaha']
  spec.email = ['abhiskush@gmail.com']

  spec.summary = 'A Rails engine gem for JWT-based authentication using BCrypt.'
  spec.description = 'Provides plug-and-play JWT authentication endpoints ' \
                     'for Rails API apps using your host auth model.'
  spec.homepage = 'https://github.com/abhiskush/jwt_auth_engine'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.0.0'

  spec.metadata['allowed_push_host'] = 'https://rubygems.org'
  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = 'https://github.com/abhiskush/jwt_auth_engine'
  spec.metadata['changelog_uri'] =
    'https://github.com/abhiskush/jwt_auth_engine/blob/main/CHANGELOG.md'
  spec.metadata['bug_tracker_uri'] =
    'https://github.com/abhiskush/jwt_auth_engine/issues'
  spec.metadata['rubygems_mfa_required'] = 'true'

  # Limit packaged files to runtime code and user-facing gem documentation.
  spec.files = Dir.glob(
    %w[
      app/**/*
      config/**/*
      lib/**/*
      sig/**/*
      CHANGELOG.md
      LICENSE.txt
      README.md
    ]
  ).select { |file| File.file?(file) }
  spec.bindir = 'exe'
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ['lib']

  spec.add_dependency 'bcrypt', '>= 3.1.18', '< 4.0'
  spec.add_dependency 'jwt', '>= 2.9.0', '< 3.0'
  spec.add_dependency 'rails', '>= 6.1.0'

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
