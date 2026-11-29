#!/usr/bin/env fish
# Enable the OpenCode user units after every apply.
#
# chezmoi installs ~/.config/systemd/user/opencode.service and the warmup
# service/timer but cannot enable them, so a freshly provisioned host would end
# up with a server that never starts. `enable --now` is idempotent.
#
# Note: applying chezmoi on the Hetzner box starts the server if it was stopped
# on purpose. Use `systemctl --user stop opencode.service` and apply elsewhere
# (or briefly remove this script) when you want it to stay down.
if test (uname -s) != Linux
  exit 0
end

if test (hostname) != hetzner
  exit 0
end

command -q systemctl; or exit 0

# No systemd user session (cron, a non-login context) means there is nothing to
# enable yet; the next interactive apply picks it up.
systemctl --user daemon-reload >/dev/null 2>&1; or exit 0

systemctl --user enable --now opencode.service opencode-warmup.timer >/dev/null 2>&1
