require "ruby_llm/tool"

class EditFileTool < RubyLLM::Tool
  description <<~DESCRIPTION
    Make edits to a text file.

    Replace 'old_string' with 'new_string' in the given file.
    'old_string' and 'new_string' MUST be different.

    If the file specified by 'path' doesn't exist, it will be created.

    This tool MUST only update files in the current directory or its subdirectories.
  DESCRIPTION

  param :path, desc: "The path to the file."
  param :old_string, desc: "Text to search for - must match exactly and must only have one match exactly."
  param :new_string, desc: "Text to replace old_str with"

  def execute(path:, old_string:, new_string:)
    puts " -- execute -- EditFile #{path}"
    return { error: "Editing dotfiles is not permitted." } if path.start_with? "."

    # enure the directory exists
    FileUtils.mkdir_p(File.dirname(path))
    # create empty content if this is a new file
    content = File.exist?(path) ? File.read(path) : ""

    File.write(path, content.sub(old_string, new_string))
  rescue => e
    puts "ERROR: " + e.message
    { error: e.message }
  end
end
