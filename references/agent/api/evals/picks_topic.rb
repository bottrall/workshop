# frozen_string_literal: true

require 'riffer/evals'

class PicksTopic < Riffer::Evals::Evaluator
  def evaluate(output:, ground_truth:, **)
    topic = JSON.parse(output)['topic']
    return result(score: 1) if topic == ground_truth

    result(score: 0, reason: "Picked #{topic.inspect}, not #{ground_truth.inspect}")
  rescue JSON::ParserError
    result(score: 0, reason: "Answered #{output.inspect}")
  end
end
