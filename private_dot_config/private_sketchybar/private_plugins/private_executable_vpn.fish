#!/usr/bin/env fish

# The $NAME variable is passed from sketchybar and holds the name of
# the item invoking this script:
# https://felixkratz.github.io/SketchyBar/config/events#events-and-scripting
#
# Only the OpenVPN client app (org.openvpn.client.app) counts. Tailscale is
# always connected here and runs as a VPN service in its own right
# (io.tailscale.ipn.macsys), so filtering on the provider's bundle id keeps it
# off the bar instead of special-casing its name.
#
# `scutil --nc list` prints one line per VPN service and marks active tunnels
# with "(Connected)", e.g.:
#   * (Connected) 1B05... VPN (org.openvpn.client.app) "<profile>" [VPN:org.openvpn.client.app]

set -l tunnel
for line in (scutil --nc list)
  if string match -q '*org.openvpn.*' -- $line; and string match -q '*(Connected)*' -- $line
    set tunnel $line
    break
  end
end

if set -q tunnel[1]
  sketchybar --set $NAME drawing=on
else
  sketchybar --set $NAME drawing=off
end
