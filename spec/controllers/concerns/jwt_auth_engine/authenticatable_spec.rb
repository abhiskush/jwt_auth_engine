# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::Authenticatable do
  subject(:instance) { host_class.new }

  let(:host_class) do
    Class.new do
      include JwtAuthEngine::Authenticatable

      attr_accessor :request
    end
  end

  describe '#authentication_error_message' do
    it 'returns nil for unknown errors' do
      message = instance.send(:authentication_error_message, StandardError.new('boom'))
      expect(message).to be_nil
    end

    it 'returns not found message for missing auth model' do
      message = instance.send(:authentication_error_message, ActiveRecord::RecordNotFound.new('x'))
      expect(message).to include('not found')
    end

    it 're-raises unknown errors in handler fallback' do
      error = StandardError.new('boom')
      expect { instance.send(:handle_authentication_error, error) }.to raise_error(error)
    end
  end

  describe '#bearer_token' do
    it 'returns token for bearer header' do
      instance.request = Struct.new(:headers).new({ 'Authorization' => 'Bearer abc123' })
      expect(instance.send(:bearer_token)).to eq('abc123')
    end

    it 'returns nil for non-bearer header' do
      instance.request = Struct.new(:headers).new({ 'Authorization' => 'Token abc123' })
      expect(instance.send(:bearer_token)).to be_nil
    end
  end
end
