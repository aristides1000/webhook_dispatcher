# frozen_string_literal: true

require 'spec_helper'

RSpec.describe WebhookDispatcher, '.parse_event' do
  include_context 'with sample webhook JSON'

  it 'parses valid JSON and returns a symbolic event identifier' do
    expect(described_class.parse_event(raw_json: valid_json)).to eq(event: :delivered, tracking: 'SKY-789')
  end

  it 'raises ArgumentError for events outside EVENT_REGEX' do
    expect { described_class.parse_event(raw_json: '{"event":"unknown.evt","tracking":"1"}') }
      .to raise_error(ArgumentError)
  end
end
