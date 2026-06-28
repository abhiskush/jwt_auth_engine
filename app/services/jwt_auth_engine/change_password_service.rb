# frozen_string_literal: true

module JwtAuthEngine
  # Changes password for an authenticated auth model record.
  class ChangePasswordService < BaseService
    attr_reader :auth_model_instance, :current_password, :new_password

    def initialize(auth_model_instance:, change_password_params:)
      @auth_model_instance = auth_model_instance
      @current_password = change_password_params[JwtAuthEngine.current_password_field]
      @new_password = change_password_params[JwtAuthEngine.new_password_field]
      super()
    end

    def call
      return failure(invalid: required_fields_message) if missing_password_fields?
      return failure(invalid: incorrect_password_message) unless current_password_valid?

      update_password
    end

    private

    def missing_password_fields?
      current_password.blank? || new_password.blank?
    end

    def current_password_valid?
      authenticate(auth_model_instance, current_password)
    end

    def update_password
      if auth_model_instance.update(JwtAuthEngine.password_field => new_password.to_s)
        success(message: 'Password changed successfully.')
      else
        failure(errors: auth_model_instance.errors.full_messages)
      end
    end

    def required_fields_message
      "#{JwtAuthEngine.current_password_field} and #{JwtAuthEngine.new_password_field} are required."
    end

    def incorrect_password_message
      "Current #{JwtAuthEngine.password_field} is incorrect."
    end
  end
end
