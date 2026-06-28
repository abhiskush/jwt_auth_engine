# frozen_string_literal: true

require 'rails_helper'

RSpec.describe JwtAuthEngine::LoginService do
  let!(:user) { User.create!(email: 'test@example.com', password: 'securepassword123') }

  describe '#call' do
    context 'with valid credentials' do
      let(:params) { { email: 'test@example.com', password: 'securepassword123' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'returns success with auth model instance' do
        expect(result[:success]).to be true
      end

      it 'returns user instance' do
        expect(result[:user]).to eq(user)
      end
    end

    context 'with case-insensitive identifier' do
      let(:params) { { email: 'TEST@EXAMPLE.COM', password: 'securepassword123' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'finds the user regardless of case' do
        expect(result[:success]).to be true
      end

      it 'returns matched user instance' do
        expect(result[:user]).to eq(user)
      end
    end

    context 'with wrong password' do
      let(:params) { { email: 'test@example.com', password: 'wrongpassword' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'returns failure with error message' do
        expect(result[:success]).to be false
      end

      it 'returns invalid credentials error' do
        expect(result[:error]).to eq('Invalid credentials.')
      end
    end

    context 'with non-existent user' do
      let(:params) { { email: 'nobody@example.com', password: 'securepassword123' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'returns failure with error message' do
        expect(result[:success]).to be false
      end

      it 'returns invalid credentials error' do
        expect(result[:error]).to eq('Invalid credentials.')
      end
    end

    context 'with blank identifier' do
      let(:params) { { email: '', password: 'securepassword123' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'returns failure with required fields message' do
        expect(result[:success]).to be false
      end

      it 'returns required fields error' do
        expect(result[:error]).to include('required')
      end
    end

    context 'with blank password' do
      let(:params) { { email: 'test@example.com', password: '' } }
      let(:result) { described_class.new(login_params: params).call }

      it 'returns failure with required fields message' do
        expect(result[:success]).to be false
      end

      it 'returns required fields error' do
        expect(result[:error]).to include('required')
      end
    end

    context 'with non-string identifier field' do
      let(:params) { { id: user.id, password: 'securepassword123' } }
      let(:result) { described_class.new(login_params: params).call }

      before do
        JwtAuthEngine.configure { |c| c.identifier_field = :id }
      end

      it 'authenticates using direct find_by branch' do
        expect(result[:success]).to be true
      end

      it 'returns the user instance' do
        expect(result[:user]).to eq(user)
      end
    end
  end
end
