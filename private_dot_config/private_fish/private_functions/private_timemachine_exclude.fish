function timemachine_exclude
  echo "Ignoring directories from time machine backup"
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

  set -l cache_paths \
    $HOME/Library/pnpm/store \
    $HOME/Library/pnpm/nodejs \
    $HOME/.bun/install/cache \
    $HOME/.gradle/caches \
    $HOME/.gradle/jdks \
    $HOME/.gradle/wrapper \
    $HOME/Library/Developer/Xcode/iOS\ DeviceSupport \
    $HOME/Library/Application\ Support/Caches \
    $HOME/Library/Group\ Containers/243LU875E5.groups.com.apple.podcasts/Library/Cache
  set -l existing_caches
  for path in $cache_paths
    test -e $path; and set -a existing_caches $path
  end
  if set -q existing_caches[1]
    sudo tmutil addexclusion -p $existing_caches
  end

  set -l app_cache_roots \
    "$HOME/Library/Application Support/Slack" \
    "$HOME/Library/Application Support/BeeperTexts" \
    "$HOME/Library/Application Support/BraveSoftware" \
    "$HOME/Library/Application Support/ai.opencode.desktop" \
    "$HOME/Library/Application Support/obsidian" \
    "$HOME/Library/Application Support/Wispr Flow"
  set -l existing_roots
  for root in $app_cache_roots
    test -d $root; and set -a existing_roots $root
  end
  if set -q existing_roots[1]
    set -l app_caches (fd '^(Cache|cache|Caches|Code Cache|GPUCache|GPUPersistentCache|GraphiteDawnCache|DawnGraphiteCache|DawnWebGPUCache|DawnCache|ShaderCache|GrShaderCache|Service Worker|CacheStorage|extensions_crx_cache|component_crx_cache|Shared Dictionary|VideoDecodeStats|WebrtcVideoStats|transcoded_cache)$' $existing_roots --unrestricted --type d --max-depth 4 --prune)
    if set -q app_caches[1]
      sudo tmutil addexclusion -p $app_caches
    end
  end
end
