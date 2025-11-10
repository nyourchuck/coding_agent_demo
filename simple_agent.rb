# frozen_string_literal: true

require 'ruby_llm'

class SimpleAgent
  def initialize
    welcome_message = ENV.fetch 'WELCOME_MESSAGE'
    puts welcome_message
  end

  def run
    # Create a chat instance
    chat = RubyLLM.chat

    # Ask a question
    response = chat.ask "What is your purpose?"

    # Output the response
    puts response.content
  end
end
