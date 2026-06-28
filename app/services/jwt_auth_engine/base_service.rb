# frozen_string_literal: true

module JwtAuthEngine
  # Base service with common success/failure response helpers.
  class BaseService
    def success(**data)
      { success: true, **data }
    end

    def failure(**data)
      { success: false, **data }
    end

    private

    def authenticate(auth_model_instance, password)
      return false if auth_model_instance.blank? || password.blank?

      auth_model_instance.public_send(authentication_method, password)
    end

    def authentication_method
      JwtAuthEngine.password_field == :password ? :authenticate : :"authenticate_#{JwtAuthEngine.password_field}"
    end
  end
end
