function opencode
  # macOS: keep the machine awake while OpenCode runs.
  # Linux (the Hetzner box): opencode.service runs the managed background
  # service, so plain `opencode` discovers it instead of starting a second one.
  if test (uname) = Darwin
    caffeinate -i /opt/homebrew/bin/opencode $argv
  else
    command opencode $argv
  end
end
