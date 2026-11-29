function ngap
  set path (pwd)
  cd ~/Documents
  git add .
  git commit -am "updates"
  gp
  cd $path
end
