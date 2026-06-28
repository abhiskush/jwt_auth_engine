# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::BaseService do
  subject(:service) { described_class.new }

  describe '#success' do
    it 'returns a hash with success: true and merged data' do
      result = service.success(message: 'done', data: [1, 2])
      expect(result).to eq({ success: true, message: 'done', data: [1, 2] })
    end
  end

  describe '#failure' do
    it 'returns a hash with success: false and merged data' do
      result = service.failure(error: 'something went wrong')
      expect(result).to eq({ success: false, error: 'something went wrong' })
    end
  end

  describe 'private authentication helpers' do
    it 'uses :authenticate by default' do
      allow(JwtAuthEngine).to receive(:password_field).and_return(:password)
      expect(service.send(:authentication_method)).to eq(:authenticate)
    end

    it 'uses custom authenticate_<field> for non-password field' do
      allow(JwtAuthEngine).to receive(:password_field).and_return(:pin)
      expect(service.send(:authentication_method)).to eq(:authenticate_pin)
    end
  end
end
