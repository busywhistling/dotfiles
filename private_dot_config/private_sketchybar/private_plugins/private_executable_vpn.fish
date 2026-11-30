#!/usr/bin/env fish

# The $NAME variable is passed from sketchybar and holds the name of
# the item invoking this script:
# https://felixkratz.github.io/SketchyBar/config/events#events-and-scripting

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
