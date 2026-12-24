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
| `--tools` | Pinned CLI downloads, Mise tools and Neovim plugins |
| `--system` | System files under `/etc` |
| `--services` | Services enabled for the next login |
| `--desktop-settings` | GTK, Nautilus and Helium preferences |
| `--shell` | Fish as the login shell |
| `--all` | All of the above for the selected components |

The full restore keeps your timezone. To set one, add
`--timezone Europe/Paris` to `--all` or `--system` with the desktop component.
For Steam and its 32-bit libraries, enable
`[multilib]` in `/etc/pacman.conf` first.

The [backup component](recovery.md#set-up-encrypted-home-backups) is
opt-in. A full desktop restore leaves existing backup jobs alone.

## Optional groups

A full restore skips these groups. Run them separately after the base setup.
Repeat `--only` to combine groups. Preview first, then add `--apply`.

```sh
./restore.sh --only docker --packages --services
./restore.sh --only gaming --only vpn --packages
./restore.sh --only databases --only monitoring --packages
```

| Group | What it adds |
| --- | --- |
| `docker` | Enables Docker at boot with `--services`. Leaves group membership alone. |
| `gaming` | Steam and 32-bit libraries. Enable multilib first. |
| `databases` | PostgreSQL, MariaDB and Valkey. Initialize your own data directories and start the services you use. |
| `vpn` | Proton VPN GUI and CLI. Sign in after login. |
| `monitoring` | Grafana, Loki, Prometheus, Tempo and Vector. Services stay off. |
| `japanese` | Fcitx5, Mozc and the input configuration tool. Choose Mozc in Fcitx5 after login. |
| `extras` | Discord, Cloudflared, Forgejo tools, Sentry CLI, act, ttyd and VHS. |
| `snapshots` | Snapper, snap-pac and Btrfs tools. See below before enabling timers. |

For a Btrfs root, run `./restore.sh --only snapshots --packages --apply`.
Check `findmnt /` and `sudo snapper list-configs`. If this is a fresh Btrfs
root without a configuration or an existing `/.snapshots`, create one with
`sudo snapper -c root create-config /`. Then run
`./restore.sh --only snapshots --services --apply` to enable the timeline
and cleanup timers for the next boot. Check [recovery](recovery.md) before
relying on them.

### Wallpapers

The desktop component installs the [five wallpapers](../extras/artwork/wallpaper)
in `~/Pictures/wallpaper`. The system phase installs the ReGreet background.
Both are included in `./restore.sh --all --apply`.

To use your own images, pass `--artwork /path/to/folder`. The folder needs a
`background.png` and a `wallpaper/` directory of PNGs.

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

- Press Super + Shift + W to pick one.
- Kelou appears beside the workspaces. Click the badge to open Kelou or
  right-click to pause or resume. Suzumushi appears during playback.
- The Kelou badge is already enabled. If you kept an older manual import,
  run `kelou setup waybar` with Kelou 1.0.4 or newer. If the files match,
  run `kelou setup waybar --adopt` to let Kelou manage the import.
- On first launch, unlock or create the login keyring when Helium asks.
  If an existing profile loses access to its storage key, the launcher stops.
  Recover the original keyring before opening that profile.
- Open the Waybar drawer to connect Tailscale for the first time.
- Fish and Hyprland use Zed as the external editor when installed. Save and
  close the tab to return to the program that opened it.
- Zed requests the extensions in its [settings](../home/.config/zed/settings.json)
  on launch. The installer leaves existing T3 Code settings alone.

## Coding assistants

GPT-6.3 Astra coordinates tasks using the [orchestration rules](../home/.config/opencode/instructions/orchestrator.md).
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

The `agents` component installs Codex from Arch. With `--tools`, it adds
Antigravity (`agy`), Grok and Hex. The `opencode` component adds Browse,
and `dev` adds Blood, Fly and Railway. The installer checks the
[pinned downloads](../settings/cli-tools.json) before writing to
`~/.local/bin`. It skips commands already on your PATH. Connect Browse
to your browser separately. Hex starts at graphical login and may ask you
to finish setup.

The `shell` component adds Fish completions for Grok. Fish runs
`grok completions fish` on first use if Grok is on your PATH.

The `skills` component installs each guide once in [~/.agents/skills](../home/.agents/skills).
Codex, OpenCode, Grok, Antigravity CLI and Zed read that directory directly.
The installer leaves provider-specific skill settings alone.

The `apps` component seeds T3 Code’s model choices, keyboard shortcuts,
fonts and layout on first install. It leaves existing settings files alone.
Sign in to your providers before using the configured models.

### Blood

`./restore.sh --only dev --only skills --packages --tools --apply` includes
Clang, the Blood compiler and the [Blood skill](../home/.agents/skills/blood/SKILL.md).
The compiler requires an x86-64-v3 CPU. The installer verifies both the
upstream installer and release archive, keeps the standard library with
the compiler under `~/.blood`, and links `~/.local/bin/blood`. It preserves
existing toolchains. Use `blood --version` to check the active version.

For a new toolchain, the installer compiles and runs the bundled
[hello example](../home/.agents/skills/blood/examples/hello.blood).
To run it again after installing the skill, use
`blood run ~/.agents/skills/blood/examples/hello.blood`.

The `nvim` and `zed` components add Blood syntax highlighting, four-space
indentation and line comments. Restart open editors after restoring.
Neovim installs its parser through nvim-treesitter. Zed loads the bundled
[extension](../extras/zed-blood) without a marketplace download.

Both editors run `blood lsp` from your PATH. Install the `dev` component
with `--packages --tools` if you need the compiler. Open a project containing
`package.blood` or `workspace.blood`. Neovim looks for a workspace first,
then a package. Standalone files still get syntax highlighting. Zed starts
the server when you trust the project.

Blood 0.0.19 provides hover information, go to definition, document and
workspace symbols, and folding ranges. It does not advertise completion or
rename. The [Zed adapter source and build instructions](../tools/zed-blood)
are included for maintainers.

To rebuild Zed’s grammar, check out the [pinned Tree-sitter source](https://github.com/anomalyco/tree-sitter-blood/tree/53868306130cb4039580b2d12bf9d57684f93ab8)
and run `tree-sitter build --wasm -o blood.wasm` there. The bundled build
uses tree-sitter-cli 0.26.9. Keep its revision in sync with
[Neovim](../home/.config/nvim/lua/config/blood.lua).
