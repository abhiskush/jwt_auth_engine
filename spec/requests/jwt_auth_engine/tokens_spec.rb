# frozen_string_literal: true

require 'rails_helper'
require 'jwt'

RSpec.describe 'Tokens', type: :request do
  let!(:user) { User.create!(email: 'refresh@example.com', password: 'securepassword123') }
  let(:payload) { { user_id: user.id, email: user.email } }

  describe 'POST /auth/refresh_token' do
    context 'with a valid refresh token' do
      let(:refresh_token) { JwtAuthEngine::TokenService.encode_refresh(payload) }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/refresh_token', headers: { 'Authorization' => "Bearer #{refresh_token}" }
      end

      it 'returns :ok status' do
        expect(response).to have_http_status(:ok)
      end

      it 'returns success as true' do
        expect(body['success']).to be true
      end

      it 'returns access token' do
        expect(body['data']['access_token']).to be_present
      end

      it 'returns refresh token' do
        expect(body['data']['refresh_token']).to be_present
      end
    end

    context 'without Authorization header' do
      it 'returns 401' do
        post '/auth/refresh_token'
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with an expired refresh token' do
      it 'returns 401' do
        expired = payload.merge(exp: 1.hour.ago.to_i, token_type: 'refresh')
        token = JWT.encode(expired, 'test-secret-key-for-jwt-auth-engine-specs', 'HS256')
        post '/auth/refresh_token', headers: { 'Authorization' => "Bearer #{token}" }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with an access token instead of refresh' do
      let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }

      it 'returns 401' do
        post '/auth/refresh_token', headers: { 'Authorization' => "Bearer #{access_token}" }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with an invalid token' do
      it 'returns 401' do
        post '/auth/refresh_token', headers: { 'Authorization' => 'Bearer invalid.token.string' }
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
