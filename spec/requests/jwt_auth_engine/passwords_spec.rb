# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Passwords', type: :request do
  let!(:user) { User.create!(email: 'pw@example.com', password: 'oldpassword123') }
  let(:payload) { { user_id: user.id, email: user.email } }
  let(:access_token) { JwtAuthEngine::TokenService.encode_access(payload) }
  let(:auth_headers) { { 'Authorization' => "Bearer #{access_token}" } }

  describe 'POST /auth/change_password' do
    def parsed_body
      JSON.parse(response.body)
    end

    context 'with valid params' do
      let(:params) { { current_password: 'oldpassword123', new_password: 'newpassword456' } }

      before do
        post '/auth/change_password', params: params, headers: auth_headers
      end

      it 'returns :ok status' do
        expect(response).to have_http_status(:ok)
      end

      it 'returns success as true' do
        expect(parsed_body['success']).to be true
      end

      it 'returns changed successfully message' do
        expect(parsed_body['data']['message']).to include('changed successfully')
      end

      it 'updates the password in the database' do
        user.reload
        expect(user.authenticate('newpassword456')).to eq(user)
      end

      it 'invalidates the old password' do
        user.reload
        expect(user.authenticate('oldpassword123')).to be false
      end
    end

    context 'with wrong current password' do
      let(:params) { { current_password: 'wrongpassword', new_password: 'newpassword456' } }

      before do
        post '/auth/change_password', params: params, headers: auth_headers
      end

      it 'returns :unauthorized status' do
        expect(response).to have_http_status(:unauthorized)
      end

      it 'returns incorrect password message' do
        expect(parsed_body['errors']).to include('incorrect')
      end
    end

    context 'with missing fields' do
      let(:params) { { current_password: '', new_password: '' } }

      before do
        post '/auth/change_password', params: params, headers: auth_headers
      end

      it 'returns :unauthorized status' do
        expect(response).to have_http_status(:unauthorized)
      end

      it 'returns required fields message' do
        expect(parsed_body['errors']).to include('required')
      end
    end

    context 'with new password too short' do
      let(:params) { { current_password: 'oldpassword123', new_password: 'ab' } }

      before do
        post '/auth/change_password', params: params, headers: auth_headers
      end

      it 'returns :unprocessable_entity status' do
        expect(response).to have_http_status(:unprocessable_entity)
      end

      it 'returns success as false' do
        expect(parsed_body['success']).to be false
      end

      it 'returns validation errors array' do
        expect(parsed_body['errors']).to be_an(Array)
      end
    end

    context 'without auth header' do
      it 'returns 401' do
        post '/auth/change_password', params: { current_password: 'a', new_password: 'b' }
        expect(response).to have_http_status(:unauthorized)
      end
    end
  end
end
