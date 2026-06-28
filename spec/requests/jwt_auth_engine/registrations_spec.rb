# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Registrations', type: :request do
  describe 'POST /auth/signup' do
    context 'with valid params' do
      let(:params) { { email: 'new@example.com', password: 'securepassword123' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/signup', params: params
      end

      it 'returns :created status' do
        expect(response).to have_http_status(:created)
      end

      it 'returns success as true' do
        expect(body['success']).to be true
      end

      it 'returns signup successful message' do
        expect(body['data']['message']).to eq('Signup successful.')
      end

      it 'returns created user email' do
        expect(body['data']['user']['email']).to eq('new@example.com')
      end

      it 'returns access token' do
        expect(body['data']['access_token']).to be_present
      end

      it 'returns refresh token' do
        expect(body['data']['refresh_token']).to be_present
      end
    end

    context 'with valid params for persistence' do
      let(:params) { { email: 'new@example.com', password: 'securepassword123' } }

      it 'persists the user in the database' do
        expect { post '/auth/signup', params: params }.to change(User, :count).by(1)
      end
    end

    context 'with missing email' do
      let(:params) { { email: '', password: 'securepassword123' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/signup', params: params
      end

      it 'returns :unprocessable_entity status' do
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it 'returns success as false' do
        expect(body['success']).to be false
      end

      it 'returns validation errors array' do
        expect(body['errors']).to be_an(Array)
      end
    end

    context 'with password too short' do
      let(:params) { { email: 'short@example.com', password: 'abc' } }
      let(:body) { JSON.parse(response.body) }

      before do
        post '/auth/signup', params: params
      end

      it 'returns :unprocessable_entity status' do
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it 'returns success as false' do
        expect(body['success']).to be false
      end
    end

    context 'with duplicate email' do
      let(:params) { { email: 'dup@example.com', password: 'securepassword123' } }
      let(:body) { JSON.parse(response.body) }

      before do
        User.create!(email: 'dup@example.com', password: 'securepassword123')
        post '/auth/signup', params: params
      end

      it 'returns :unprocessable_entity status' do
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it 'returns taken uniqueness message' do
        expect(body['errors'].join).to match(/taken/i)
      end
    end
  end
end
