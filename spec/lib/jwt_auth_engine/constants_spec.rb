# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::Constants do
  it 'defines JWT_SECRET_CONFIG_KEY' do
    expect(described_class::JWT_SECRET_CONFIG_KEY).to eq('jwt_secret_key')
  end

  it 'defines DEFAULT_AUTH_MODEL' do
    expect(described_class::DEFAULT_AUTH_MODEL).to eq('User')
  end

  it 'defines DEFAULT_IDENTIFIER_FIELD' do
    expect(described_class::DEFAULT_IDENTIFIER_FIELD).to eq(:email)
  end

  it 'defines DEFAULT_PASSWORD_FIELD' do
    expect(described_class::DEFAULT_PASSWORD_FIELD).to eq(:password)
  end

  it 'defines DEFAULT_ACCESS_TOKEN_EXPIRY' do
    expect(described_class::DEFAULT_ACCESS_TOKEN_EXPIRY).to eq(8.hours)
  end

  it 'defines DEFAULT_REFRESH_TOKEN_EXPIRY' do
    expect(described_class::DEFAULT_REFRESH_TOKEN_EXPIRY).to eq(7.days)
  end
end
