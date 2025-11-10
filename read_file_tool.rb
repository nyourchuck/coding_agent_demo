# frozen_string_literal: true

require "ruby_llm/tool"

class ReadFileTool < RubyLLM::Tool
  description <<~EOS
    Read the contents of a given relative file path.
    Use when you want to see what's inside a file.
    Do not use this with directory names.
  EOS
  param :path, type: :string, desc: "Relative path to file in the working directory."

  def execute(path:)
    puts " -- execute -- ReadFile #{path}"
    return { error: "Reading dotfiles is not permitted." } if path.start_with? "."
    return { error: "File not found" } unless File.exist?(path)

    File.read(path).dump
  rescue StandardError => error
    { error: error.message }
  end
end
