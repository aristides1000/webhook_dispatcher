# frozen_string_literal: true

require 'json'

# Parses JSON webhook payloads and classifies shipping webhook events.
module WebhookDispatcher
  EVENT_REGEX = /^shipment\.(created|in_transit|delivered|exception)$/

  def self.parse_event(raw_json:)
    payload = JSON.parse(raw_json.to_s)
    event_name = payload.fetch('event').to_s
    raise ArgumentError, "Unsupported event: #{event_name}" unless EVENT_REGEX.match?(event_name)

    { event: event_name.sub('shipment.', '').to_sym, tracking: payload.fetch('tracking').to_s }
  end
end
