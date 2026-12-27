# frozen_string_literal: true

# rbs_inline: enabled

class Inbox::Services::SuggestTopic
  # @rbs @provider: Riffer::Providers::Anthropic?

  # @rbs provider: Riffer::Providers::Anthropic?
  # @rbs return: void
  def initialize(provider: AnthropicProvider.call)
    @provider = provider
  end

  # @rbs message: String
  # @rbs topics: Array[String]
  # @rbs return: String?
  def call(message, topics:)
    return unless @provider

    agent = Inbox::Agents::TopicPicker.new(provider: @provider)
    answer = agent.generate(Inbox::Logic::TopicQuestion.call(message, topics:)).structured_output
    topic = answer&.fetch(:topic)
    topic if topics.include?(topic)
  rescue Riffer::APIError, Faraday::Error
    nil
  end
end
