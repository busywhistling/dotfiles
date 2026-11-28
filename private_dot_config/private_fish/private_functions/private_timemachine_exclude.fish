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

  sudo tmutil addexclusion -p $HOME/.local/share
  sudo tmutil addexclusion -p $HOME/.agent-browser
  sudo tmutil addexclusion -p $HOME/Pictures
  sudo tmutil addexclusion -p $HOME/Movies
  sudo tmutil addexclusion -p $HOME/Music
  sudo tmutil addexclusion -p $HOME/Library/Containers/com.utmapp.UTM/
  sudo tmutil addexclusion -p $HOME/Library/Containers/com.utmapp.QEMUHelper/
  sudo tmutil addexclusion -p $HOME/Documents/Zwift/

  sudo tmutil addexclusion -p $HOME/.lima/_disks
  sudo tmutil addexclusion -p $HOME/.android
  sudo tmutil addexclusion -p $HOME/.cache
  sudo tmutil addexclusion -p $HOME/.nono
  sudo tmutil addexclusion -p $HOME/.npm
  sudo tmutil addexclusion -p $HOME/.pulumi
  sudo tmutil addexclusion -p $HOME/.rustup
  sudo tmutil addexclusion -p $HOME/.thumbnails
  sudo tmutil addexclusion -p $HOME/.Trash
  sudo tmutil addexclusion -p $HOME/Library/Application\ Support/com.apple.container
end
