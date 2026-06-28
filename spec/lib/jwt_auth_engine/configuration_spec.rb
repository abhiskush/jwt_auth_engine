# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::Configuration do
  subject(:config) { described_class.new }

  describe '#jwt_secret_key' do
    context 'when not set' do
      it 'raises MissingSecretKey' do
        expect { config.jwt_secret_key }.to raise_error(JwtAuthEngine::MissingSecretKey)
      end
    end

    context 'when set' do
      before { config.jwt_secret_key = 'my-secret' }

      it 'returns the configured secret' do
        expect(config.jwt_secret_key).to eq('my-secret')
      end
    end
  end

  describe '#auth_model' do
    it 'defaults to User' do
      expect(config.auth_model).to eq('User')
    end

    it 'returns configured value' do
      config.auth_model = 'Account'
      expect(config.auth_model).to eq('Account')
    end
  end

  describe '#identifier_field' do
    it 'defaults to :email' do
      expect(config.identifier_field).to eq(:email)
    end

    it 'returns configured value' do
      config.identifier_field = :username
      expect(config.identifier_field).to eq(:username)
    end
  end

  describe '#password_field' do
    it 'defaults to :password' do
      expect(config.password_field).to eq(:password)
    end

    it 'returns configured value' do
      config.password_field = :pin
      expect(config.password_field).to eq(:pin)
    end
  end

  describe '#access_token_expiry' do
    it 'defaults to 8 hours' do
      expect(config.access_token_expiry).to eq(8.hours)
    end

    it 'returns configured value' do
      config.access_token_expiry = 1.hour
      expect(config.access_token_expiry).to eq(1.hour)
    end
  end

  describe '#refresh_token_expiry' do
    it 'defaults to 7 days' do
      expect(config.refresh_token_expiry).to eq(7.days)
    end

    it 'returns configured value' do
      config.refresh_token_expiry = 30.days
      expect(config.refresh_token_expiry).to eq(30.days)
    end
  end
end
