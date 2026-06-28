# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine do
  it 'has a version number' do
    expect(JwtAuthEngine::VERSION).not_to be_nil
  end

  describe '.configuration' do
    it 'returns a Configuration instance' do
      expect(described_class.configuration).to be_a(JwtAuthEngine::Configuration)
    end

    it 'memoizes the configuration instance' do
      expect(described_class.configuration).to equal(described_class.configuration)
    end
  end

  describe '.configure' do
    it 'yields the configuration' do
      described_class.configure do |config|
        expect(config).to be_a(JwtAuthEngine::Configuration)
      end
    end
  end

  describe '.auth_model_class' do
    it 'resolves the configured model class' do
      expect(described_class.auth_model_class).to eq(User)
    end

    it 'caches the resolved class' do
      described_class.auth_model_class
      expect(described_class.auth_model_class).to eq(User)
    end

    context 'when model does not exist' do
      before do
        described_class.configure { |c| c.auth_model = 'NonExistentModel' }
        described_class.instance_variable_set(:@resolved_auth_model_class, nil)
        described_class.instance_variable_set(:@resolved_auth_model_name, nil)
      end

      it 'raises AuthModelNotFound' do
        expect { described_class.auth_model_class }.to raise_error(JwtAuthEngine::AuthModelNotFound)
      end
    end

    context 'when model does not inherit from ActiveRecord::Base' do
      before do
        stub_const('PlainClass', Class.new)
        described_class.configure { |c| c.auth_model = 'PlainClass' }
        described_class.instance_variable_set(:@resolved_auth_model_class, nil)
        described_class.instance_variable_set(:@resolved_auth_model_name, nil)
      end

      it 'raises InvalidAuthModel' do
        expect { described_class.auth_model_class }.to raise_error(JwtAuthEngine::InvalidAuthModel)
      end
    end
  end

  describe '.auth_model_name' do
    it 'returns the underscored model name as a symbol' do
      expect(described_class.auth_model_name).to eq(:user)
    end
  end

  describe '.identifier_field' do
    it 'returns the configured identifier field' do
      expect(described_class.identifier_field).to eq(:email)
    end
  end

  describe '.password_field' do
    it 'returns the configured password field' do
      expect(described_class.password_field).to eq(:password)
    end
  end

  describe '.password_digest_field' do
    it 'returns :<password_field>_digest' do
      expect(described_class.password_digest_field).to eq(:password_digest)
    end
  end

  describe '.current_password_field' do
    it 'returns :current_<password_field>' do
      expect(described_class.current_password_field).to eq(:current_password)
    end
  end

  describe '.new_password_field' do
    it 'returns :new_<password_field>' do
      expect(described_class.new_password_field).to eq(:new_password)
    end
  end

  describe '.auth_model_token_payload_key' do
    it 'returns :<auth_model_name>_<primary_key>' do
      expect(described_class.auth_model_token_payload_key).to eq(:user_id)
    end
  end
end
