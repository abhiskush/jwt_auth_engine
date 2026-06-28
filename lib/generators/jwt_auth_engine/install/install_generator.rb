# frozen_string_literal: true

require 'rails/generators'
require 'rails/generators/migration'

module JwtAuthEngine
  module Generators
    # Generator that installs initializer, migration, and model concern wiring.
    class InstallGenerator < Rails::Generators::Base
      include Rails::Generators::Migration

      source_root File.expand_path('templates', __dir__)

      AUTH_MODEL_CONCERN_INCLUDE = 'include JwtAuthEngine::AuthModelConcern'

      class_option :auth_model,
                   type: :string, default: 'User', banner: 'User',
                   desc: 'Auth model class name (e.g., User, Account, Admin::User)'

      class_option :identifier_field,
                   type: :string, default: 'email', banner: 'email',
                   desc: 'Identifier field for login (e.g., email, username)'

      class_option :password_field,
                   type: :string, default: 'password', banner: 'password',
                   desc: 'Password attribute name for has_secure_password'

      def create_initializer
        @auth_model = options[:auth_model]
        @identifier_field = options[:identifier_field].to_sym
        @password_field = options[:password_field].to_sym
        template 'jwt_auth_engine_initializer.rb.tt', 'config/initializers/jwt_auth_engine.rb'
      end

      def copy_migration
        @auth_model_table = options[:auth_model].tableize
        @identifier_field = options[:identifier_field].to_sym
        @password_digest_field = :"#{options[:password_field]}_digest"
        @migration_class_name = "AddJwtAuthEngineColumnsTo#{@auth_model_table.classify.tr('::', '')}"
        @migration_version = host_active_record_migration_version

        migration_template(
          'add_jwt_auth_engine_columns_migration.rb.tt',
          "db/migrate/add_jwt_auth_engine_columns_to_#{@auth_model_table}.rb"
        )
      end

      def create_auth_model_concern
        template 'auth_model_concern.rb.tt', 'app/models/concerns/jwt_auth_engine/auth_model_concern.rb'
      end

      def inject_auth_model_concern
        return warn_missing_auth_model_file unless File.exist?(auth_model_path)
        return note_existing_auth_model_concern if auth_model_concern_included?

        inject_into_class auth_model_path, options[:auth_model], "  #{AUTH_MODEL_CONCERN_INCLUDE}\n\n"
      end

      def self.next_migration_number(dirname)
        if defined?(ActiveRecord::Generators::Base)
          ActiveRecord::Generators::Base.next_migration_number(dirname)
        else
          Time.now.utc.strftime('%Y%m%d%H%M%S')
        end
      end

      private

      def auth_model_path
        "app/models/#{options[:auth_model].underscore}.rb"
      end

      def warn_missing_auth_model_file
        warning_message = "#{auth_model_path} not found. " \
                          "Add `#{AUTH_MODEL_CONCERN_INCLUDE}` to #{options[:auth_model]} manually."
        say_status :warning, warning_message, :yellow
      end

      def auth_model_concern_included?
        File.read(auth_model_path).include?(AUTH_MODEL_CONCERN_INCLUDE)
      end

      def note_existing_auth_model_concern
        message = "#{auth_model_path} already includes JwtAuthEngine::AuthModelConcern"
        say_status :identical, message, :blue
      end

      def host_active_record_migration_version
        return ActiveRecord::Migration.current_version if ActiveRecord::Migration.respond_to?(:current_version)

        "#{ActiveRecord::VERSION::MAJOR}.#{ActiveRecord::VERSION::MINOR}"
      end
    end
  end
end
