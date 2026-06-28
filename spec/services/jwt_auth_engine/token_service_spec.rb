# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::TokenService do
  let(:payload) { { user_id: 1, email: 'test@example.com' } }

  describe '.encode_access' do
    let(:token) { described_class.encode_access(payload) }
    let(:decoded) { described_class.decode_access(token) }

    it 'returns a JWT string' do
      expect(token).to be_a(String)
    end

    it 'returns a token with three segments' do
      expect(token.split('.').length).to eq(3)
    end

    it 'encodes the payload with access token_type' do
      expect(decoded[:token_type]).to eq('access')
    end

    it 'encodes payload user_id' do
      expect(decoded[:user_id]).to eq(1)
    end

    it 'encodes payload email' do
      expect(decoded[:email]).to eq('test@example.com')
    end

    it 'includes an exp claim' do
      expect(decoded[:exp]).to be_a(Integer)
    end

    it 'includes exp claim in the future' do
      expect(decoded[:exp]).to be > Time.now.to_i
    end
  end

  describe '.encode_refresh' do
    let(:token) { described_class.encode_refresh(payload) }
    let(:decoded) { described_class.decode_refresh(token) }

    it 'returns a JWT string' do
      expect(token).to be_a(String)
    end

    it 'encodes the payload with refresh token_type' do
      expect(decoded[:token_type]).to eq('refresh')
    end
  end

  describe '.decode_access' do
    context 'with a valid access token' do
      let(:token) { described_class.encode_access(payload) }
      let(:decoded) { described_class.decode_access(token) }

      it 'returns the decoded payload' do
        expect(decoded[:user_id]).to eq(1)
      end
    end

    context 'with an expired token' do
      it 'raises TokenExpired' do
        expired_payload = payload.merge(exp: 1.hour.ago.to_i, token_type: 'access')
        token = JWT.encode(expired_payload, 'test-secret-key-for-jwt-auth-engine-specs', 'HS256')
        expect { described_class.decode_access(token) }.to raise_error(JwtAuthEngine::TokenExpired)
      end
    end

    context 'with an invalid token' do
      it 'raises InvalidToken' do
        expect { described_class.decode_access('invalid.token.here') }.to raise_error(JwtAuthEngine::InvalidToken)
      end
    end

    context 'with a refresh token' do
      it 'raises InvalidTokenType' do
        token = described_class.encode_refresh(payload)
        expect { described_class.decode_access(token) }.to raise_error(JwtAuthEngine::InvalidTokenType)
      end
    end
  end

  describe '.decode_refresh' do
    context 'with a valid refresh token' do
      let(:token) { described_class.encode_refresh(payload) }
      let(:decoded) { described_class.decode_refresh(token) }

      it 'returns the decoded payload' do
        expect(decoded[:user_id]).to eq(1)
      end
    end

    context 'with an expired token' do
      it 'raises TokenExpired' do
        expired_payload = payload.merge(exp: 1.hour.ago.to_i, token_type: 'refresh')
        token = JWT.encode(expired_payload, 'test-secret-key-for-jwt-auth-engine-specs', 'HS256')
        expect { described_class.decode_refresh(token) }.to raise_error(JwtAuthEngine::TokenExpired)
      end
    end

    context 'with an access token' do
      it 'raises InvalidTokenType' do
        token = described_class.encode_access(payload)
        expect { described_class.decode_refresh(token) }.to raise_error(JwtAuthEngine::InvalidTokenType)
      end
    end
  end
end
