# frozen_string_literal: true

require "ruby_llm/tool"

class DirectoryListingTool < RubyLLM::Tool
  description "List files and directories in a given path"
  param :path, type: :string, desc: "Directory path to list"


  def execute(path: "")
    working_path = "./" + path
    puts " -- executing -- #{self.class} -- #{working_path}"
    directory_contents = Dir.glob(File.join(working_path, '*'))

    content_data = directory_contents.map do |entry|
      {
        name: File.basename(entry),
        type: File.directory?(entry) ? 'directory' : 'file',
        size: File.size(entry)
      }
    end

    content_data.to_json
  end
end
