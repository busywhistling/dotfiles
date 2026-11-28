function note --description 'Open this month\'s journal note in the Obsidian vault'
  set -l path (pwd)
  set -l inbox_location "$HOME/Documents/0_Inbox"
  set -l curr_month (date +"%Y-%m")
  set -l inboxfile "Journal-$curr_month.md"

  mkdir -p $inbox_location
  cd $inbox_location

  if test -e $inboxfile
    # Newest entries go on top: two blank lines, cursor in insert mode at line 1.
    nvim -c "call append(0,['',''])" -c "normal! gg" -c "startinsert" $inboxfile
  else
    nvim $inboxfile
  end

  cd $path
end
