function preload_backup_credentials
  set -l keys primary_username primary_password primary_restic
  set -a keys archive_username archive_password archive_restic

  set -l failed 0
  for key in $keys
    set -l var "BACKUP_CRED_"(string upper $key)
    set -e $var 2>/dev/null
    set -g $var (backup_credential $key 2>/dev/null)
    test -n "$$var"; or set failed 1
  end
  return $failed
end
