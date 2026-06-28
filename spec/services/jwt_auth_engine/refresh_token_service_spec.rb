# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::RefreshTokenService do
  let!(:user) { User.create!(email: 'test@example.com', password: 'securepassword123') }

  describe '#call' do
    context 'with a valid refresh token' do
      let(:payload) { { user_id: user.id, email: user.email } }
      let(:refresh_token) { JwtAuthEngine::TokenService.encode_refresh(payload) }
      let(:result) { described_class.new(refresh_token: refresh_token).call }

      it 'returns success with the auth model instance' do
        expect(result[:success]).to be true
      end

      it 'returns user instance' do
        expect(result[:user]).to eq(user)
      end
    end

    context 'with a blank token' do
      let(:result) { described_class.new(refresh_token: '').call }

      it 'returns failure' do
        expect(result[:success]).to be false
      end

      it 'returns required message' do
        expect(result[:error]).to include('required')
      end
    end

    context 'with nil token' do
      let(:result) { described_class.new(refresh_token: nil).call }

      it 'returns failure' do
        expect(result[:success]).to be false
      end

      it 'returns required message' do
        expect(result[:error]).to include('required')
      end
    end

    context 'with an expired refresh token' do
      let(:result) do
        payload = { user_id: user.id, email: user.email, exp: 1.hour.ago.to_i, token_type: 'refresh' }
        token = JWT.encode(payload, 'test-secret-key-for-jwt-auth-engine-specs', 'HS256')
        described_class.new(refresh_token: token).call
      end

      it 'returns failure' do
        expect(result[:success]).to be false
      end

      it 'returns expired message' do
        expect(result[:error]).to include('expired')
      end
    end

    context 'with an invalid token' do
      let(:result) { described_class.new(refresh_token: 'invalid.token.here').call }

      it 'returns failure' do
        expect(result[:success]).to be false
      end

      it 'returns invalid token message' do
        expect(result[:error]).to include('Invalid')
      end
    end

    context 'with an access token instead of refresh' do
      let(:payload) { { user_id: user.id, email: user.email } }
      let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }
      let(:result) { described_class.new(refresh_token: access_token).call }

      it 'returns failure about wrong token type' do
        expect(result[:success]).to be false
      end

      it 'returns expected token type message' do
        expect(result[:error]).to include('expected')
      end
    end

    context 'when user no longer exists' do
      let(:payload) { { user_id: 99_999, email: 'gone@example.com' } }
      let(:refresh_token) { JwtAuthEngine::TokenService.encode_refresh(payload) }
      let(:result) { described_class.new(refresh_token: refresh_token).call }

      it 'returns failure that user not found' do
        expect(result[:success]).to be false
      end

      it 'returns not found message' do
        expect(result[:error]).to include('not found')
      end
    end
  end
end
