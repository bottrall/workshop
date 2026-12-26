# frozen_string_literal: true

require 'test_helper'
require_relative '../../evals/picks_topic'

describe PicksTopic do
  def evaluate(output, topic: 'Billing')
    scored = PicksTopic.new.evaluate(output:, ground_truth: topic)
    [scored.score, scored.reason]
  end

  describe '#evaluate' do
    it "scores an answer that isn't JSON 0, and says what it was" do
      assert_equal [0, 'Answered "No idea"'], evaluate('No idea')
    end

    it 'scores another topic 0, and says which' do
      assert_equal [0, 'Picked "Bugs", not "Billing"'], evaluate('{"topic":"Bugs"}')
    end

    it 'scores the right topic 1' do
      assert_equal [1, nil], evaluate('{"topic":"Billing"}')
    end

    it 'scores no topic 1 when none fits' do
      assert_equal [1, nil], evaluate('{"topic":null}', topic: nil)
    end
  end
end
