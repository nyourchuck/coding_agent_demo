#!/usr/bin/env ruby
# frozen_string_literal: true

require 'ruby_llm'
require 'dotenv'
Dotenv.load('.env.local')

RubyLLM.configure do |config|
  config.openrouter_api_key = ENV.fetch 'OPENROUTER_KEY'
  config.openai_api_base = 'https://openrouter.ai/api.v1'
  config.default_model = 'anthropic/claude-sonnet-4.5'

  config.log_file = './ruby_llm.log'
  config.log_level = :debug
end

require_relative './simple_agent'
SimpleAgent.new.run
