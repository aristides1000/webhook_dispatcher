# frozen_string_literal: true

RSpec.shared_context 'with sample webhook JSON' do
  let(:valid_json) { '{"event":"shipment.delivered","tracking":"SKY-789"}' }
end
