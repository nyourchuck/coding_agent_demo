# frozen_string_literal: true

require 'ruby_llm'
require_relative 'directory_listing_tool'
require_relative 'read_file_tool'
require_relative 'edit_file_tool'
require_relative 'git_tool'

class SimpleAgent
  def initialize
    welcome_message = ENV.fetch 'WELCOME_MESSAGE'
    puts welcome_message
  end

  def run
    @chat = RubyLLM.chat
    @chat.with_tool(DirectoryListingTool)
    @chat.with_tool(ReadFileTool)
    @chat.with_tool(EditFileTool)
    @chat.with_tool(GitTool)

    puts "Chat with agent, type 'exit' to exit:"
    loop do
      puts ">>"
      input = gets.chomp
      break if ['exit', 'quit', 'bye'].include?(input.downcase)

      response = @chat.ask(input)
      puts "AI:\n#{response.content}"
      display_cost(response)
    end
  end

  def display_cost(response)
    puts "---"
    model = RubyLLM.models.find(response.model_id)
    if model.input_price_per_million && model.output_price_per_million
      in_cost  = response.input_tokens  * model.input_price_per_million  / 1_000_000.0
      out_cost = response.output_tokens * model.output_price_per_million / 1_000_000.0
      puts "Estimated cost: $#{format('%.6f', in_cost + out_cost)}"
    end

    # Totals so far in the conversation
    total = @chat.messages.sum { |m| (m.input_tokens || 0) + (m.output_tokens || 0) }
    puts "Conversation total tokens: #{total}"
  end

end
