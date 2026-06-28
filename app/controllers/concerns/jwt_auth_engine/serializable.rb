# frozen_string_literal: true

module JwtAuthEngine
  # Concern that serializes auth model fields for API responses.
  module Serializable
    extend ActiveSupport::Concern

    private

    def serialize_auth_model_instance(auth_model_instance)
      if auth_model_instance.respond_to?(JwtAuthEngine.identifier_field)
        identifier_value = auth_model_instance.public_send(JwtAuthEngine.identifier_field)
      end

      primary_key = auth_model_instance.class.primary_key
      primary_key_value = auth_model_instance.public_send(primary_key)

      { primary_key => primary_key_value, JwtAuthEngine.identifier_field => identifier_value }.compact
    end
  end
end
