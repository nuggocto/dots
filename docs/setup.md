# Setup

[Full install](../README.md#full-restore) · [Backups](maintenance.md)

Run these commands from the `dots` directory. Leave off `--apply` to preview
each change. Run `./restore.sh --help` for all options.

## Choose components

`--only` selects a component and its [dependencies](../settings/components.json).
Repeat it to combine components. Without extra flags, the installer copies
the selected files and skips package installation.

```sh
# Desktop and apps, including the shell and themes
./restore.sh --only desktop --only apps --packages --aur --apply

# Neovim with its tools and locked plugins
./restore.sh --only nvim --packages --tools --apply

# Zed with Oxfmt and Oxlint
./restore.sh --only zed --packages --tools --apply

# SQL clients and LazySQL
./restore.sh --only sql --packages --tools --apply
```

| Flag | What it adds |
| --- | --- |
| `--packages` | A full Arch upgrade, selected packages and fonts where needed |
| `--aur` | AUR packages through Yay |
| `--tools` | Pinned Mise tools and Neovim plugins for the selected components |
| `--system` | System files under `/etc` |
| `--services` | Services enabled for the next login |
| `--desktop-settings` | GTK, Nautilus and Helium preferences |
| `--shell` | Fish as the login shell |
| `--all` | All of the above for the selected components |

The full restore keeps your timezone. To set one, add
`--timezone Europe/Paris` to `--all` or `--system` with the desktop component.
If you add Steam or 32-bit libraries to the package lists, enable
`[multilib]` in `/etc/pacman.conf` first.

The [backup component](recovery.md#set-up-encrypted-home-backups) is
opt-in. A full desktop restore leaves existing backup jobs alone.

## Git

```sh
./restore.sh --only git --packages --apply
```

This installs Git, GitHub CLI and Lazygit. Keep your name, email and signing
settings in `~/.config/git/local.conf`. Git ignores that file in this repo.

## Laptop and desktop

The installer picks the laptop profile when it finds a system battery.
Override it with `--profile laptop` or `--profile desktop`.

Both profiles lock after three minutes and turn off the screen ten seconds
later. The laptop profile shows the battery in Waybar and suspends the
machine after 15 minutes of inactivity.

Keep `--hardware auto` on a new machine. It uses each monitor's preferred
resolution and automatic scaling. My saved layout (`--hardware source`)
assumes a 2880×1800 eDP-1 panel at 2× scale. Run `hyprctl monitors all`
to see your displays.

The desktop installer selects CPU microcode and Intel or AMD Vulkan drivers.
For NVIDIA, check the [Arch driver guide](https://wiki.archlinux.org/title/NVIDIA)
for your GPU and kernel before starting Hyprland.

## Fonts

With `--packages`, the theme, Neovim and Zed components install eight
[OpenMono Nerd](https://openmono.com/) fonts in
`/usr/local/share/fonts/OpenMonoNerd`. ReGreet needs them system-wide.

The installer uses `~/Downloads/OpenMonoAll.zip` if its SHA-256 checksum
matches [release 1.002](https://github.com/anomalyco/openmono/releases/tag/v1.002).
Otherwise it downloads that release and verifies it. It skips matching fonts.

## First login

- Put wallpapers in `~/Pictures/wallpaper`. Press Super + Shift + W to pick one.
- Kelou appears beside the workspaces. Click the badge to open Kelou or
  right-click to pause or resume. Suzumushi appears during playback.
- The Kelou badge is already enabled. If you kept an older manual import,
  run `kelou setup waybar` with Kelou 1.0.4 or newer. If the files match,
  run `kelou setup waybar --adopt` to let Kelou manage the import.
- Open the Waybar drawer to connect Tailscale for the first time.
- Fish and Hyprland use Zed as the external editor when installed. Save and
  close the tab to return to the program that opened it.
- Zed requests the extensions in its [settings](../home/.config/zed/settings.json)
  on launch. The installer leaves existing T3 Code settings alone.

## Coding assistants

Claude Opus coordinates tasks using the [orchestration rules](../home/.config/opencode/instructions/orchestrator.md).
DeepSeek Flash handles scoped work. Two GPT-6.3 Astra agents review changes
and combine worker reports. Sign in to each provider separately.

The orchestrator asks before delegating. The worker asks before editing
files or running shell commands. The reviewer can request approval for
Git inspection commands. The synthesizer cannot edit files or run commands.

Direct reads of `.env` and `.env.*` files are denied. Review commands before
approving them because shell commands and searches can still expose secrets.

The [MCP servers](../home/.config/opencode/opencode.json) are disabled
by default. Review the command or URL for each server you want to use,
then set its `disabled` field to `false` in your local
`~/.config/opencode/opencode.json`.

`dots sync` leaves permissions and MCP settings out of imports. A restore
with `--apply` replaces your local OpenCode settings with the public defaults.
The installer [backs up the previous files](maintenance.md#recover-a-file).

The optional [browse helper](https://opencode.ai/browse/install) needs its
own installation and browser connection.

The installer keeps existing Claude skill directories.

The `skills` component copies [shared skills](../home/.agents/skills) to
`~/.agents/skills`. The `agents` component links them into Claude and registers
six language skills and FastAPI in `~/.gemini/config/skills.json` for Antigravity.
Install the Claude and Hex CLIs separately.

If T3 Code uses an isolated Antigravity profile, link its `config/skills.json`
to the Gemini file after first launch. If the profile already has a skills
file, merge the entries to keep your existing settings.
