function sync_repos
  set path (pwd)
  set root $HOME/Development

  cd $root
  printf "\nMaintaining Development\n"
  hub sync --color

  printf "\nSyncing submodules\n"
  for repo in (git submodule foreach --quiet 'echo $sm_path')
    pushd $root/$repo >/dev/null
    printf "\nMaintaining $repo\n"
    hub sync --color
    popd >/dev/null
  end

  cd $path

  ls $root/ > ~/Documents/gitclones.md
end
