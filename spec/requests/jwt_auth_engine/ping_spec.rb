# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Ping endpoints', type: :request do
  describe 'GET /auth/ping' do
    let(:body) { JSON.parse(response.body) }

    before do
      get '/auth/ping'
    end

    it 'returns :ok status' do
      expect(response).to have_http_status(:ok)
    end

    it 'returns success as true' do
      expect(body['success']).to be true
    end

    it 'returns pong message' do
      expect(body['data']['message']).to eq('pong!')
    end
  end

  describe 'GET /auth/authenticated_ping' do
    context 'without auth header' do
      it 'returns unauthorized' do
        get '/auth/authenticated_ping'
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with valid access token' do
      let!(:user) { User.create!(email: 'ping@example.com', password: 'securepassword123') }
      let(:payload) { { user_id: user.id, email: user.email } }
      let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }
      let(:body) { JSON.parse(response.body) }

      before do
        get '/auth/authenticated_ping', headers: { 'Authorization' => "Bearer #{access_token}" }
      end

      it 'returns :ok status' do
        expect(response).to have_http_status(:ok)
      end

      it 'returns message containing user email' do
        expect(body['data']['message']).to include('ping@example.com')
      end

      it 'returns message containing authenticated keyword' do
        expect(body['data']['message']).to include('authenticated')
      end
    end

    context 'with expired access token' do
      let!(:user) { User.create!(email: 'ping@example.com', password: 'securepassword123') }

      it 'returns unauthorized' do
        payload = { user_id: user.id, email: user.email, exp: 1.hour.ago.to_i, token_type: 'access' }
        token = JWT.encode(payload, 'test-secret-key-for-jwt-auth-engine-specs', 'HS256')
        get '/auth/authenticated_ping', headers: { 'Authorization' => "Bearer #{token}" }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with a refresh token instead of access' do
      let!(:user) { User.create!(email: 'ping@example.com', password: 'securepassword123') }
      let(:payload) { { user_id: user.id, email: user.email } }
      let(:refresh_token) { JwtAuthEngine::TokenService.encode_refresh(payload) }

      it 'returns unauthorized' do
        get '/auth/authenticated_ping', headers: { 'Authorization' => "Bearer #{refresh_token}" }
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
