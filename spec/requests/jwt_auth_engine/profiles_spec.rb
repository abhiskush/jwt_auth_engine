# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Profiles', type: :request do
  let!(:user) { User.create!(email: 'profile@example.com', password: 'securepassword123') }
  let(:payload) { { user_id: user.id, email: user.email } }
  let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }

  describe 'GET /auth/me' do
    context 'with valid access token' do
      let(:body) { JSON.parse(response.body) }

      before do
        get '/auth/me', headers: { 'Authorization' => "Bearer #{access_token}" }
      end

      it 'returns :ok status' do
        expect(response).to have_http_status(:ok)
      end

      it 'returns success as true' do
        expect(body['success']).to be true
      end

      it 'returns the correct user email' do
        expect(body['data']['user']['email']).to eq('profile@example.com')
      end

      it 'returns the correct user id' do
        expect(body['data']['user']['id']).to eq(user.id)
      end
    end

    context 'without auth header' do
      it 'returns 401' do
        get '/auth/me'
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'with invalid token' do
      it 'returns 401' do
        get '/auth/me', headers: { 'Authorization' => 'Bearer invalid.token' }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context 'when user has been deleted' do
      it 'returns 401' do
        token = access_token # generate before destroying
        user.destroy!
        get '/auth/me', headers: { 'Authorization' => "Bearer #{token}" }
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
