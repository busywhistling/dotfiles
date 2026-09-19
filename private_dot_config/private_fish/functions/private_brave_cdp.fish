function brave_cdp
  "/Applications/Brave Origin.app/Contents/MacOS/Brave Origin" \
    --remote-debugging-port=9222 \
    --user-data-dir=$HOME/.local/share/agent-browser-brave-profile \
    --no-first-run \
    --no-default-browser-check
end
