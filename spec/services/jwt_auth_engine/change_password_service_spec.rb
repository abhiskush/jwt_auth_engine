# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::ChangePasswordService do
  let!(:user) { User.create!(email: 'test@example.com', password: 'oldpassword123') }

  describe '#call' do
    context 'with valid current and new password' do
      let(:params) { { current_password: 'oldpassword123', new_password: 'newpassword456' } }
      let(:result) { described_class.new(auth_model_instance: user, change_password_params: params).call }

      it 'returns success' do
        expect(result[:success]).to be true
      end

      it 'returns changed successfully message' do
        expect(result[:message]).to include('changed successfully')
      end

      it 'updates the password' do
        result
        user.reload
        expect(user.authenticate('newpassword456')).to eq(user)
      end
    end

    context 'with wrong current password' do
      let(:params) { { current_password: 'wrongpassword', new_password: 'newpassword456' } }
      let(:result) { described_class.new(auth_model_instance: user, change_password_params: params).call }

      it 'returns failure' do
        expect(result[:success]).to be false
      end

      it 'returns incorrect password message' do
        expect(result[:invalid]).to include('incorrect')
      end
    end

    context 'with blank current password' do
      let(:params) { { current_password: '', new_password: 'newpassword456' } }
      let(:result) { described_class.new(auth_model_instance: user, change_password_params: params).call }

      it 'returns failure with required message' do
        expect(result[:success]).to be false
      end

      it 'returns required message' do
        expect(result[:invalid]).to include('required')
      end
    end

    context 'with blank new password' do
      let(:params) { { current_password: 'oldpassword123', new_password: '' } }
      let(:result) { described_class.new(auth_model_instance: user, change_password_params: params).call }

      it 'returns failure with required message' do
        expect(result[:success]).to be false
      end

      it 'returns required message' do
        expect(result[:invalid]).to include('required')
      end
    end

    context 'with new password too short (validation failure)' do
      let(:params) { { current_password: 'oldpassword123', new_password: '123' } }
      let(:result) { described_class.new(auth_model_instance: user, change_password_params: params).call }

      it 'returns failure with validation errors' do
        expect(result[:success]).to be false
      end

      it 'returns errors array' do
        expect(result[:errors]).to be_an(Array)
      end
    end
  end
end
