# frozen_string_literal: true

# rbs_inline: enabled

module Inbox::Logic::TopicQuestion
  extend self

  # @rbs message: String
  # @rbs topics: Array[String]
  # @rbs return: String
  def call(message, topics:)
    { topics:, message: }.to_json
  end
end
