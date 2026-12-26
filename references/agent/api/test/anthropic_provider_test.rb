# frozen_string_literal: true

require 'test_helper'

describe AnthropicProvider do
  describe '.call' do
    it 'returns nothing without a key' do
      assert_nil AnthropicProvider.call(api_key: nil)
    end

    it 'returns a provider with one' do
      assert_instance_of Riffer::Providers::Anthropic, AnthropicProvider.call(api_key: 'key')
    end
  end
end
