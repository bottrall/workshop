# frozen_string_literal: true

require_relative '../boot'
require_relative 'picks_topic'

examples = JSON.parse(File.read("#{__dir__}/messages.json"), symbolize_names: true)
topics, messages = examples.fetch_values(:topics, :messages)
scenarios = messages.map do |message|
  { input: Inbox::Logic::TopicQuestion.call(message.fetch(:text), topics:), ground_truth: message.fetch(:topic) }
end

run = Riffer::Evals::EvaluatorRunner.run(agent: Inbox::Agents::TopicPicker, scenarios:, evaluators: [PicksTopic])
messages.zip(run.scenario_results) do |message, scenario|
  outcome = scenario.results.first
  puts "#{(outcome.score * 100).round}% #{message.fetch(:text)} #{outcome.reason}".rstrip
end
puts "#{(run.scores.fetch(PicksTopic) * 100).round}% overall"
