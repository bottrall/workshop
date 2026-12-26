# frozen_string_literal: true

require 'test_helper'

describe Inbox::Services::SuggestTopic do
  let(:provider) { Riffer::Providers::Mock.new }
  let(:text) { 'I was charged twice' }
  let(:topics) { %w[Billing Bugs] }

  def suggest(from: provider)
    Inbox::Services::SuggestTopic.new(provider: from).call(text, topics:)
  end

  def failing(error)
    Riffer::Providers::Mock.new.tap { |mock| mock.define_singleton_method(:generate_text) { |**| raise error } }
  end

  describe '#call' do
    it 'suggests nothing without a provider' do
      assert_nil suggest(from: nil)
    end

    it 'suggests nothing when the answer is badly formed' do
      provider.stub_response('No idea')

      assert_nil suggest
    end

    it "drops a topic that isn't one of the team's" do
      provider.stub_response('{"topic":"Hats"}')

      assert_nil suggest
    end

    [Riffer::APIError.new('Overloaded'), Faraday::TimeoutError.new].each do |error|
      it "suggests nothing after a #{error.class}" do
        assert_nil suggest(from: failing(error))
      end
    end

    it 'asks about the message and suggests the topic it gets' do
      provider.stub_response('{"topic":"Billing"}')
      topic = suggest
      prompts = provider.calls.map { |call| call.fetch(:messages).last.fetch(:content) }

      assert_equal ['Billing', [Inbox::Logic::TopicQuestion.call(text, topics:)]], [topic, prompts]
    end
  end
end
