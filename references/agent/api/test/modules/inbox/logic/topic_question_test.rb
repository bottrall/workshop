# frozen_string_literal: true

require 'test_helper'

describe Inbox::Logic::TopicQuestion do
  describe '.call' do
    it 'gives the topics and the message as JSON' do
      assert_equal(
        '{"topics":["Billing"],"message":"I was \"charged\" twice"}',
        Inbox::Logic::TopicQuestion.call('I was "charged" twice', topics: ['Billing'])
      )
    end
  end
end
