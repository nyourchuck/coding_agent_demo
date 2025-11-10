# frozen_string_literal: true

require 'ruby_llm'
require_relative 'directory_listing_tool'
require_relative 'read_file_tool'

class SimpleAgent
  def initialize
    welcome_message = ENV.fetch 'WELCOME_MESSAGE'
    puts welcome_message
  end

  def run
    @chat = RubyLLM.chat
    @chat.with_tool(DirectoryListingTool)
    @chat.with_tool(ReadFileTool)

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
