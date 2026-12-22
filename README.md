# dots

[![Check dotfiles](https://github.com/nuggocto/dots/actions/workflows/check.yml/badge.svg?branch=shrek)](https://github.com/nuggocto/dots/actions/workflows/check.yml)

My Arch Linux setup for Hyprland, Waybar, Fish, Ghostty, Neovim and Zed.
The installer detects a laptop battery and adjusts Waybar and idle settings.
You can also choose a profile or install just the apps you want.

![The installer lists available components, restores Neovim in a temporary home and verifies the files.](media/dots.gif)

[Full-resolution MP4](media/dots.mp4) · [Browse the configs](home/.config)

## Preview the setup

Start with x86_64 Arch Linux and a network connection. Log in at a local
console as a regular user with sudo access. You'll need Git and Python 3.12
or newer.

```sh
sudo pacman -Syu --needed git python
git clone https://github.com/nuggocto/dots.git
cd dots
./restore.sh --verify
./restore.sh --all
```

The last two commands check the files and preview the restore.
**The installer only makes changes when you add `--apply`.**

## Full restore

**The [firewall](system/etc/nftables.conf) blocks new SSH connections.**
If you rely on SSH, allow SSH before enabling the firewall. Review the
[system settings](system/etc) and [package lists](packages) first.

A full restore upgrades Arch, installs AUR packages through Yay, copies
the configs and makes Fish your login shell. It also enables NetworkManager
and ReGreet, sets a US keyboard layout and uses the `en_US.UTF-8` locale.
Git preferences are a [separate step](docs/setup.md#git).

The installer also downloads [seven CLI tools](settings/cli-tools.json) and
checks their SHA-256 hashes. It keeps existing commands. See the
[optional groups and bundled wallpapers](docs/setup.md#optional-groups)
before you start if you want to bring those over too.

OpenCode asks before running shell commands, editing files or delegating
to a subagent. MCP servers start disabled. See the
[OpenCode settings](docs/setup.md#coding-assistants) before enabling them.

Close Helium so the installer can update its settings. Stay at the terminal
to review package prompts and AUR builds.

```sh
./restore.sh --all --apply
```

Reboot and choose Hyprland with UWSM in ReGreet.

## Install one component

Run `./restore.sh --list` to see the choices. For example, to install
Neovim with its tools and plugins, preview the command, then apply it.

```sh
./restore.sh --only nvim --packages --tools
./restore.sh --only nvim --packages --tools --apply
```

## Everyday use

| Shortcut or command | Action |
| --- | --- |
| Super + Return | Open Ghostty |
| Super + K | Show keyboard shortcuts |
| Super + Shift + T | Switch between Kanagawa Dragon and Rosé Pine Dawn |
| Super + Shift + W | Pick an image from `~/Pictures/wallpaper` |
| `update` | Open the update menu |
| `update --check` | Check for updates without installing them |

## Check your machine

Run `./dots doctor` to check the desktop, fonts, editor, packages and backup
timers. Use `--offline` to skip the AUR maintainer lookup. Run `./dots diff`
to see which home files differ from the checkout. It prints paths only.

A desktop restore links `dots` into `~/.local/bin`. Keep the checkout in place
or rerun the desktop restore after moving it.

## Save changes back to dots

After changing a tool's settings or updating Neovim plugins, run these
commands from the checkout.

```sh
./dots sync
./dots sync --apply
git diff
```

The first command previews the files. The second copies portable settings
into the checkout and updates the manifest. Check `git status` for new files.
Use `--only nvim` or
`--only opencode` to [sync selected tools](docs/maintenance.md#sync-your-settings).

## Guides

- [Setup](docs/setup.md) covers individual components, hardware and first login.
- [Updates](docs/updates.md) covers Waybar, AUR reviews, cleanup and [Thorn support](docs/updates.md#check-thorn-support).
- [Recovery](docs/recovery.md) covers broken updates and encrypted home backups.
- [Backups and maintenance](docs/maintenance.md) explains how to recover files and check your edits.

My work uses the [MIT licence](LICENSE). See [third-party credits](NOTICE.md)
for the other licences.
