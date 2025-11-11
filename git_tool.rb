require "git"
require "ruby_llm/tool"

class GitTool < RubyLLM::Tool
  description <<~DESCRIPTION
    Commits all changes to git.

    Commit message must be at least 4 words.

    This tool MUST ONLY be used to commit files when prompted by the user.
  DESCRIPTION

  param :message, desc: "The commit message."

  def execute(message:)
    puts " -- execute -- GitCommit"

    g = Git.open("./")

    g.add
    g.commit message
  rescue => e
    puts "ERROR: " + e.message
    { error: e.message }
  end
end
