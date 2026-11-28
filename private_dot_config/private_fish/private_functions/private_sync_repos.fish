function sync_repos
  set path (pwd)

  printf "\nMaintaining 2_dev\n"
  cd "/Users/paramjit/Development/2_dev"
  hub sync --color

  cd /Users/paramjit/Development
  printf "\nSyncing downloaded repos\n"
  for repo in (ls)
    cd $repo
    printf "\nMaintaining $repo\n"
    hub sync --color
    cd ..
  end

  cd $path

  ls ~/Development/ > ~/Documents/5_notes/gitclones.typ
end
