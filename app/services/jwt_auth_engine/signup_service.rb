# frozen_string_literal: true

module JwtAuthEngine
  # Creates a new auth model record from signup parameters.
  class SignupService < BaseService
    attr_reader :signup_params

    def initialize(signup_params:)
      @signup_params = signup_params
      super()
    end

    def call
      auth_model_instance = JwtAuthEngine.auth_model_class.new(signup_params)

      if auth_model_instance.save
        success(JwtAuthEngine.auth_model_name => auth_model_instance)
      else
        failure(errors: auth_model_instance.errors.full_messages)
      end
    end
  end
end
