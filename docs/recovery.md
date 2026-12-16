# Recovery

A root snapshot and a home backup protect different files. Check where your
home directory lives before you rely on either.

```sh
findmnt -T /
findmnt -T "$HOME"
sudo snapper list-configs
sudo snapper -c root list
```

On my laptop, `/` and `/home` use separate Btrfs subvolumes. Snapper covers
the root subvolume. Restic backs up my home directory to another drive.

## After a broken update

1. Run `update --history`. Find the package versions, log path and snapshot
   IDs for the transaction. If the desktop won't start, switch to a console
   with Ctrl + Alt + F3 and log in.
2. Check `sudo snapper -c root list` for the pre-update snapshot. Use
   `sudo snapper -c root status 123..0` to compare snapshot 123 with the
   current system. Substitute your own snapshot number.
3. For a damaged config, compare the snapshot copy under
   `/.snapshots/123/snapshot/etc/` with the current file. Save a copy of
   your edits before restoring any file. For home configs, see the
   [installer backups](maintenance.md#recover-a-file).
4. If the machine won't boot, start an Arch installation USB. Identify
   the root, home and boot partitions with `lsblk -f` and check the installed
   system's fstab before mounting them. See the [Arch recovery guide](https://wiki.archlinux.org/title/Chroot).
   A separate boot partition can still contain a newer kernel after a
   root rollback. Check the kernel, modules and initramfs together.

## Set up encrypted home backups

The optional `backup` component uses Restic. It runs hourly when a separate
drive is mounted at `/run/media/$USER/Backups`. It skips disconnected
drives and refuses a destination on the same physical disk as your home.

For a new repository, install the component and generate a password once.
For an existing repository, restore its original password instead. Keep
a separate copy in a password manager before relying on the backup.

```sh
./restore.sh --only backup --packages --services --apply
(umask 077; set -C; python3 -c 'import secrets; print(secrets.token_hex(32))' > ~/.config/restic/password)
systemctl --user start home-backup.timer
```

Connect the drive. Check the mount and run the first backup manually.

```sh
mountpoint "/run/media/$USER/Backups"
systemctl --user start home-backup.service
journalctl --user -u home-backup.service -n 25
```

The [excludes](../home/.config/restic/excludes) skip caches, build outputs
and the password file. The supplied script checks the repository after
backup and leaves old snapshots in place. Monitor free space on the drive.

## Test a restore

Use the original machine's hostname in the repository path if it changed.
Choose a small file listed by `restic ls latest` and restore it to a
temporary directory first.

```sh
export RESTIC_REPOSITORY="/run/media/$USER/Backups/$(uname -n)-restic"
export RESTIC_PASSWORD_FILE="$HOME/.config/restic/password"
restic snapshots
restic check
recovered=$(mktemp -d)
restic restore latest --target "$recovered" --include "$HOME/.bashrc"
diff -u "$HOME/.bashrc" "$recovered$HOME/.bashrc"
```

A difference can mean the file changed after the backup. Inspect the
restored copy before replacing anything.
