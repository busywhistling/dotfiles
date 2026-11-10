function timemachine_exclude
  echo "Ignoring directories from time machine backup"
  fd "^\.yarn\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    --exclude node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.venv\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^node_modules\$" ~/Documents \
    --unrestricted --type d --prune -E .next -E 4_gitclones \
    -x sudo tmutil addexclusion -p {}
  fd "^\.git\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.next\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.turbo\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^\.cargo\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 
  fd "^target\$" ~/Documents \
    --unrestricted --type d --prune -E 4_gitclones -E node_modules \
    -x sudo tmutil addexclusion -p {} 

  sudo tmutil addexclusion -p $HOME/Documents/4_gitclones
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
