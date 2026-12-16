# Release notes

## 1.0.0 (unreleased)

This first release covers my Arch Linux setup for laptops and desktops.

- Preview the install with `./restore.sh --all`. Add `--apply` to run it.
- Choose a [profile or individual apps](docs/setup.md). Both profiles use
  Hyprland, Waybar, Fish, Ghostty and OpenMono Nerd.
- Use Zed as the default editor or open Neovim with LazyVim. The installer
  waits for Neovim's language tools and parsers to finish installing.
- Check the machine with `dots doctor` and compare configs with `dots diff`.
- Review [updates and file backups](docs/maintenance.md). The optional
  [Restic setup](docs/recovery.md) needs a separate drive.

Before a full install, read the [firewall and OpenCode warnings](README.md#full-restore).
