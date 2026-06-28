# frozen_string_literal: true

module JwtAuthEngine
  # Authenticates identifier/password and returns the matched auth model.
  class LoginService < BaseService
    def initialize(login_params:)
      @identifier = login_params[JwtAuthEngine.identifier_field]
      @password = login_params[JwtAuthEngine.password_field]
      super()
    end

    def call
      if identifier.blank? || password.blank?
        return failure(error: "#{JwtAuthEngine.identifier_field} and #{JwtAuthEngine.password_field} are required.")
      end

      auth_model_instance = find_auth_model_instance

      if authenticate(auth_model_instance, password)
        success(JwtAuthEngine.auth_model_name => auth_model_instance)
      else
        failure(error: 'Invalid credentials.')
      end
    end

    private

    attr_reader :identifier, :password

    def find_auth_model_instance
      model = JwtAuthEngine.auth_model_class

      unless case_insensitive_identifier_field?(model)
        return model.find_by(JwtAuthEngine.identifier_field => identifier)
      end

      identifier_column = model.connection.quote_column_name(JwtAuthEngine.identifier_field)
      model.where("LOWER(#{identifier_column}) = ?", identifier.to_s.downcase).first
    end

    def case_insensitive_identifier_field?(model)
      identifier_type = model.type_for_attribute(JwtAuthEngine.identifier_field.to_s).type
      %i[string text].include?(identifier_type)
    end
  end
end
