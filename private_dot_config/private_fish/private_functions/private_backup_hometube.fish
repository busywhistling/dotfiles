function backup_hometube
  # Dated SQLite snapshots of the hometube database on hetzner, stored under
  # ~/Documents/backups/hometube for the existing restic pass. The live database
  # is copied with sqlite3's backup API, which is safe while hometube-server runs.
  set -l backup_root ~/Documents/backups/hometube
  set -l date_stamp (date +%F)
  set -l dest $backup_root/hometube-$date_stamp.db
  set -l partial $dest.partial
  set -l remote_dir /home/paramjit/.cache/hometube-backup
  set -l remote_db $remote_dir/hometube.db
  set -l source_db /home/paramjit/2_dev/vps/hometube/data/hometube.db

  if test -f $dest
    printf "hometube: %s already backed up\n" $date_stamp
    return 0
  end

  mkdir -p $backup_root
  chmod 700 ~/Documents/backups $backup_root

  # Drop partial files left behind by earlier failed runs.
  for stale in (ls -1 $backup_root 2>/dev/null)
    if string match -q 'hometube-*.db.partial' -- $stale
      rm -f $backup_root/$stale $backup_root/$stale-shm $backup_root/$stale-wal
    end
  end

  printf "hometube: snapshotting %s\n" $source_db
  ssh -o ConnectTimeout=10 -o BatchMode=yes hetzner "rm -rf $remote_dir; and mkdir -p $remote_dir; and sqlite3 $source_db \".backup $remote_db\""
  if test $status -ne 0
    printf "hometube: remote snapshot failed\n" >&2
    return 1
  end

  printf "hometube: copying snapshot to %s\n" $dest
  rsync -rtz --partial hetzner:$remote_db $partial
  set -l rsync_status $status
  ssh -o ConnectTimeout=10 -o BatchMode=yes hetzner "rm -rf $remote_dir"
  if test $rsync_status -ne 0
    rm -f $partial
    printf "hometube: transfer failed\n" >&2
    return 1
  end

  set -l integrity (sqlite3 $partial 'PRAGMA integrity_check;' 2>&1)
  if test "$integrity" != ok
    rm -f $partial
    printf "hometube: integrity check failed: %s\n" "$integrity" >&2
    return 1
  end

  # The integrity check opens the WAL-mode snapshot, which leaves an empty
  # -wal and a -shm file behind. Neither is needed to restore the database.
  rm -f $partial-shm $partial-wal

  chmod 600 $partial
  mv $partial $dest

  # Keep the seven most recent dated snapshots.
  set -l snapshots
  for entry in (ls -1 $backup_root)
    if string match -qr '^hometube-[0-9]{4}-[0-9]{2}-[0-9]{2}\.db$' -- $entry
      set -a snapshots $backup_root/$entry
    end
  end
  set -l excess (math (count $snapshots) - 7)
  if test $excess -gt 0
    for old in $snapshots[1..$excess]
      printf "hometube: pruning %s\n" (path basename $old)
      rm -f $old
    end
  end

  printf "hometube: backup complete: %s\n" $dest
  return 0
end
