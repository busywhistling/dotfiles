function ngap
  set -l path (pwd)
  cd ~/Documents; or return

  # Format before staging so the pre-commit hook has nothing left to change.
  if type -q rumdl
    rumdl fmt . >/dev/null
  end

  git add .
  git commit -am "updates"
  gp
  cd $path
end
