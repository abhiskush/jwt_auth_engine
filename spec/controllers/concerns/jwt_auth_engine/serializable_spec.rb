# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::Serializable do
  subject(:serializer) { host_class.new }

  let(:host_class) do
    Class.new do
      include JwtAuthEngine::Serializable
    end
  end

  let(:model_with_identifier_class) do
    Class.new do
      def self.primary_key
        'id'
      end

      attr_reader :id

      def initialize(id:, email:)
        @id = id
        @email = email
      end

      attr_reader :email
    end
  end

  let(:model_without_identifier_class) do
    Class.new do
      def self.primary_key
        'id'
      end

      attr_reader :id

      def initialize(id:)
        @id = id
      end
    end
  end

  it 'serializes identifier when model responds to it' do
    record = model_with_identifier_class.new(id: 7, email: 's@example.com')
    result = serializer.send(:serialize_auth_model_instance, record)

    expect(result).to eq({ 'id' => 7, email: 's@example.com' })
  end

  it 'omits identifier when model does not respond to identifier field' do
    record = model_without_identifier_class.new(id: 8)
    result = serializer.send(:serialize_auth_model_instance, record)

    expect(result).to eq({ 'id' => 8 })
  end
end
