# Updates

Run `update` in a terminal or choose **Update** in the power menu.
The desktop component installs the updater. Include `--aur` during setup
if you want Yay to build AUR packages.

The Waybar drawer checks every two hours. Hover over the icon for package
names and warnings. Left-click to open the menu or right-click to refresh.
The icon disappears when there are no updates or warnings. Background
checks never install anything.

## Commands

| Command | What it does |
| --- | --- |
| `update --check` | List available updates, security fixes and source warnings |
| `update --all` | Upgrade Arch, review AUR builds, then offer global Mise upgrades |
| `update --official` | Run a full pacman upgrade |
| `update --aur` | Review newer AUR packages one at a time |
| `update --health` | Check disk space, power, pacman, snapshots and Arch news |
| `update --security` | Show the full arch-audit report |
| `update --clean` | Review orphaned packages and old cached versions before removal |
| `update --thorn` | Compare global Mise versions with Thorn |
| `update --thorn-refresh` | Fetch a fresh comparison from GitHub |
| `update --history` | Show versions, review warnings, snapshot IDs and log paths |

Read the Arch news before upgrading. Check advisory versions against
upstream release notes. Snapper and snap-pac are optional. A snapshot ID
in the log records its creation. Check that it still exists before relying on it.

## Review an AUR build

1. Check the maintainer, download domains and signing keys against the
   [trusted list](../home/.config/arch-update/trusted.json). Waybar flags
   foreign packages outside that list.
2. Read the recipe and install scripts. The preview compares them with
   Yay's cache, which can differ from your installed version. Source checks
   can miss downloads made inside build scripts.
3. Check Yay's final diff and dependencies before approving. Yay fetches
   the recipe separately, so it can change after the preview.

Some builds also install debug symbols. If you see `yay-debug` or
`typora-debug`, check the package details with `pacman -Qi` and compare
them with the build log. Keep the warning for any package you haven't
verified.

GPG checks cached archives against their detached signatures. Missing files
stay pending. After installation, the updater checks the cached recipe
revision and signatures again. If that check fails, the previous approval
stays in place and the installed package remains on disk.

Reports in `~/.local/state/arch-update` keep the old and new source details.
Use `update --history` to find the relevant log.

## What the counts mean

A newer GitHub release can appear before an AUR package is ready. The
updater lists these releases separately when it can compare numeric
versions. It caches tags for six hours and waits at least 30 minutes after
a failed request. Changes without a version bump can go unnoticed.

The updater also looks for official packages with matching names, including
names without `-bin` or `-git`. Check the version before switching. The
official package may be older.

Checks send foreign package names to the AUR. To exclude local builds from
that lookup, add their names to `~/.config/arch-update/local-packages`, one
per line. The updater distinguishes missing AUR entries from packages it
has never seen.

## Check Thorn support

Run `update --thorn` to compare your global Mise versions with the
[Thorn registry](https://github.com/anomalyco/thorn-packages). The report
counts a tool only when the project homepage matches and the registry
lists every version you use. A match still needs testing on your machine.

Waybar checks once a week while it's running. The first check sets a
baseline. After that, a desktop notification lists new matches. Run
`update --thorn-refresh` to check immediately. If GitHub is unavailable,
the command shows the last successful report and marks it stale.

The checker reads release and registry metadata. It never installs Thorn,
runs a recipe or changes Mise. The [project list](../home/.config/hypr/scripts/thorn_status.py)
maps Mise names to registry entries. New tools without a mapping appear
as unknown projects.

## Development tools

Use `--packages --tools` during setup. Launchers in `~/.local/bin` run the
versions pinned in Mise. Approving a global upgrade changes the pins on
this machine and keeps the previous versions. Project pins and the files
in this repo stay unchanged.

- [Development tools](../home/.config/mise/config.toml) include Air, Atlas
  Community, Checkov, Cloudflare CLI, Goose, grpcurl, k6, the PlanetScale
  CLI, Terraform and terraform-docs. Use `npm:cf` for Cloudflare's `cf` and
  `cloudflare` commands. Mise's bare `cf` alias selects Cloud Foundry.
- [Oxfmt and Oxlint](../home/.config/mise/conf.d/oxc.toml) come with
  `dev`, `nvim` and `zed`. Zed's Oxc extension runs its own language servers.
- [LazySQL](../home/.config/mise/conf.d/sql.toml) comes with `sql`.
