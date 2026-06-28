# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Sessions', type: :request do
  let!(:user) { User.create!(email: 'login@example.com', password: 'securepassword123') }

  describe 'POST /auth/login' do
    context 'with valid credentials' do
      let(:params) { { email: 'login@example.com', password: 'securepassword123' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/login', params: params
      end

      it 'returns :ok status' do
        expect(response).to have_http_status(:ok)
      end

      it 'returns success as true' do
        expect(body['success']).to be true
      end

      it 'returns login successful message' do
        expect(body['data']['message']).to eq('Login successful.')
      end

      it 'returns user email' do
        expect(body['data']['user']['email']).to eq('login@example.com')
      end

      it 'returns access token' do
        expect(body['data']['access_token']).to be_present
      end

      it 'returns refresh token' do
        expect(body['data']['refresh_token']).to be_present
      end
    end

    context 'with invalid credentials' do
      let(:params) { { email: 'login@example.com', password: 'wrongpassword' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/login', params: params
      end

      it 'returns :unauthorized status' do
        expect(response).to have_http_status(:unauthorized)
      end

      it 'returns success as false' do
        expect(body['success']).to be false
      end

      it 'returns invalid credentials error' do
        expect(body['errors']).to eq('Invalid credentials.')
      end
    end

    context 'with missing fields' do
      let(:params) { { email: '', password: '' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/login', params: params
      end

      it 'returns :unauthorized status' do
        expect(response).to have_http_status(:unauthorized)
      end

      it 'returns required fields message' do
        expect(body['errors']).to include('required')
      end
    end

    context 'with case-insensitive email' do
      let(:params) { { email: 'LOGIN@EXAMPLE.COM', password: 'securepassword123' } }

      it 'authenticates successfully' do
        post '/auth/login', params: params
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'DELETE /auth/logout' do
    let(:payload) { { user_id: user.id, email: user.email } }
    let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }

    it 'returns success (stateless logout)' do
      delete '/auth/logout', headers: { 'Authorization' => "Bearer #{access_token}" }
      expect(response).to have_http_status(:no_content)
    end

    context 'without auth header' do
      it 'returns unauthorized' do
        delete '/auth/logout'
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
