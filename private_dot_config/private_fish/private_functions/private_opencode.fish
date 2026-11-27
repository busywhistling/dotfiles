function opencode
  # macOS: keep the machine awake while OpenCode runs.
  if test (uname) = Darwin
    caffeinate -i /opt/homebrew/bin/opencode $argv
  else
    command opencode $argv
  end
end
