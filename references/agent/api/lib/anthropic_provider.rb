# frozen_string_literal: true

# rbs_inline: enabled

module AnthropicProvider
  extend self

  SECONDS_TO_ANSWER = 20

  # @rbs api_key: String?
  # @rbs return: Riffer::Providers::Anthropic?
  def call(api_key: ENV.fetch('ANTHROPIC_API_KEY', nil))
    return unless api_key

    connection = Faraday.new(request: { timeout: SECONDS_TO_ANSWER })
    Riffer::Providers::Anthropic.new(client: Riffer::Providers::Anthropic::Client.new(api_key:, connection:))
  end
end
