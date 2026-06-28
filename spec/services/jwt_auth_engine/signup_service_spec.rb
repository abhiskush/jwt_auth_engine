# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::SignupService do
  describe '#call' do
    context 'with valid params' do
      let(:params) { { email: 'user@example.com', password: 'securepassword123' } }
      let(:result) { described_class.new(signup_params: params).call }

      it 'returns success with the created auth model instance' do
        expect(result[:success]).to be true
      end

      it 'returns user as User' do
        expect(result[:user]).to be_a(User)
      end

      it 'returns persisted user' do
        expect(result[:user]).to be_persisted
      end

      it 'returns user with expected email' do
        expect(result[:user].email).to eq('user@example.com')
      end
    end

    context 'with invalid params (missing password)' do
      let(:params) { { email: 'user@example.com', password: '' } }
      let(:result) { described_class.new(signup_params: params).call }

      it 'returns failure with errors' do
        expect(result[:success]).to be false
      end

      it 'returns errors as array' do
        expect(result[:errors]).to be_an(Array)
      end

      it 'returns non-empty errors' do
        expect(result[:errors]).not_to be_empty
      end
    end

    context 'with duplicate identifier' do
      before { User.create!(email: 'user@example.com', password: 'securepassword123') }

      let(:params) { { email: 'user@example.com', password: 'anotherpassword1' } }
      let(:result) { described_class.new(signup_params: params).call }

      it 'returns failure with uniqueness error' do
        expect(result[:success]).to be false
      end

      it 'returns taken validation error' do
        expect(result[:errors].join).to match(/taken/i)
      end
    end

    context 'with password too short' do
      let(:params) { { email: 'short@example.com', password: '1234' } }
      let(:result) { described_class.new(signup_params: params).call }

      it 'returns failure with validation error' do
        expect(result[:success]).to be false
      end

      it 'returns non-empty errors' do
        expect(result[:errors]).not_to be_empty
      end
    end
  end
end
