function timemachine_exclude
  echo "Ignoring directories from time machine backup"
  # Exclude the dependency and build directories inside these roots one by one,
  # never the roots themselves, so Time Machine still keeps the source trees.
  set -l roots ~/Documents ~/Development
  fd "^\.yarn\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    --exclude node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.venv\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^node_modules\$" $roots \
    --unrestricted --type d --prune -E .next \
    -x sudo tmutil addexclusion -p {}
  fd "^\.git\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.next\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.turbo\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.cargo\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^target\$" $roots \
    --unrestricted --type d --prune -E node_modules \
    -x sudo tmutil addexclusion -p {} 

  sudo tmutil addexclusion -p /Users/paramjit/.local/share
  sudo tmutil addexclusion -p /Users/paramjit/.agent-browser
  sudo tmutil addexclusion -p /Users/paramjit/Pictures
  sudo tmutil addexclusion -p /Users/paramjit/Movies
  sudo tmutil addexclusion -p /Users/paramjit/Music
  sudo tmutil addexclusion -p /Users/paramjit/Library/Containers/com.utmapp.UTM/
  sudo tmutil addexclusion -p /Users/paramjit/Library/Containers/com.utmapp.QEMUHelper/
  sudo tmutil addexclusion -p /Users/paramjit/Documents/Zwift/

  sudo tmutil addexclusion -p /Users/paramjit/.lima/_disks
  sudo tmutil addexclusion -p /Users/paramjit/.android
  sudo tmutil addexclusion -p /Users/paramjit/.cache
  sudo tmutil addexclusion -p /Users/paramjit/.nono
  sudo tmutil addexclusion -p /Users/paramjit/.npm
  sudo tmutil addexclusion -p /Users/paramjit/.pulumi
  sudo tmutil addexclusion -p /Users/paramjit/.rustup
  sudo tmutil addexclusion -p /Users/paramjit/.thumbnails
  sudo tmutil addexclusion -p /Users/paramjit/.Trash
  sudo tmutil addexclusion -p /Users/paramjit/Library/Application\ Support/com.apple.container
end
