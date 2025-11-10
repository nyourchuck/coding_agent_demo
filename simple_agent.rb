# frozen_string_literal: true

require 'ruby_llm'

class SimpleAgent
  def initialize
    welcome_message = ENV.fetch 'WELCOME_MESSAGE'
    puts welcome_message
  end

  def run
    @chat = RubyLLM.chat
    puts "Chat with agent, type 'exit' to exit:"
    loop do
      puts ">>"
      input = gets.chomp
      break if ['exit', 'quit', 'bye'].include?(input.downcase)

      response = @chat.ask(input)
      puts "AI:\n#{response.content}"
    end
  end
end
