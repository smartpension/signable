# frozen_string_literal: true

require 'spec_helper'

describe Signable::Envelope do
  describe '#update' do
    it 'raises an error' do
      expect { described_class.new.update }.to raise_error('not available')
    end
  end

  describe '#delete' do
    it 'raises an error' do
      expect { described_class.new.delete }.to raise_error('not available')
    end
  end

  describe '#cancel' do
    it 'calls cancel on the Client object passing envelopes endpoint and fingerprint column value' do
      envelope = described_class.new(fingerprint: 'FINGERPRINT_COLUMN_VALUE')

      expect(described_class.client).to receive(:cancel).with('envelopes', 'FINGERPRINT_COLUMN_VALUE')

      envelope.cancel
    end
  end

  describe '#download' do
    it 'returns the file of the envelope with the fingerprint column value' do
      Signable.configure do |config|
        config.base_url = 'api.signable.co.uk'
        config.api_key  = 'key'
      end
      stub_request(:get, 'https://api.signable.co.uk/v1/envelopes/FINGERPRINT/download')
        .to_return(status: 200, body: 'zip', headers: { 'Content-Type' => 'application/zip' })

      response = described_class.new(fingerprint: 'FINGERPRINT').download

      expect(response.ok?).to be(true)
      expect(response.http_response.body).to eq('zip')
    end
  end

  describe '#remind' do
    it 'calls remind on the Client object passing envelopes endpoint and fingerprint column value' do
      envelope = described_class.new(fingerprint: 'FINGERPRINT_COLUMN_VALUE')

      expect(described_class.client).to receive(:remind).with('envelopes', 'FINGERPRINT_COLUMN_VALUE')

      envelope.remind
    end
  end
end
