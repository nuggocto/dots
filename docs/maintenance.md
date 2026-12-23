# Backups and maintenance

## Check for drift

Run `dots diff` from anywhere after a desktop restore, or `./dots diff`
from this checkout. Use `--only nvim` to narrow the comparison. The checker
renders your home path and profile before comparing files. If you installed
my saved monitor layout, include `--hardware source`.

A difference can be intentional. Apps rewrite settings, and the public
snapshot omits personal paths and account data. Check each path before
copying anything. The command checks managed home files, not unrelated
files, system settings or package versions. It exits with status 1 when
files differ. It never writes the changes back.

`dots doctor` checks the full desktop. A partial install can report missing
programs. A running timer doesn't prove a backup completed. Follow the
[recovery guide](recovery.md) to test one.

## Sync your settings

Apps write to your home directory. Git tracks a separate copy under
`home/`. Run `dots sync` to see which files you can bring back.
Nothing runs in the background.

For example, after changing OpenCode tabs and updating Neovim plugins,
run these commands from the checkout.

```sh
dots sync --only opencode --only nvim
dots sync --only opencode --only nvim --apply
git status --short
git diff
./scripts/check.sh
```

Before a release, run `./dots sync` without `--only` to check every component.
Run `./dots doctor` to compare pinned tools with the installed versions.

Run `./restore.sh --list` to see component names.
Sync checks only the components you name. Use `--home PATH` to read another
home directory.

- **ADD** means sync found a new file. Git lists it as untracked after
  `--apply`. Open the file to review it. Plain `git diff` skips untracked files.
- **UPDATE** means the file has portable changes. With `--apply`, sync
  writes those files and their hashes to the checkout. You decide what to
  stage, commit and push.
- **KEEP** means Git already has edits to that file. Review them first.
  To replace them, preview with `dots sync --only nvim --overwrite` and
  repeat with `--apply`. A stale manifest must be [refreshed](#edit-the-dotfiles)
  after manual edits. Unpacked release archives have no Git history to check.

### Neovim parser updates

When Lazy updates `nvim-treesitter`, it runs a fresh Neovim process to
repair missing parser revisions, update the parsers and check their queries.
The Neovim restore runs the same check even when plugin versions match.

If a plugin update stops early, close Neovim and run the check from a terminal.

```sh
nvim --clean -l ~/.config/nvim/lua/config/update_parsers.lua
```

Reopen Neovim after it succeeds so existing sessions reload the parsers.

### What gets copied

Run `dots sync --only skills` to preview changes under `~/.agents/skills/`.
Add `--apply` to copy them into `home/.agents/skills/`. Each skill needs
a regular `SKILL.md`. Sync also picks up Markdown files directly under
`references/` and common licence and notice files. Review new scripts
and other assets separately. Check redistribution rights before publishing.

Sync checks files in the manifest and looks for new files directly inside
these directories under `~/.config/`.

| Directory | New files |
| --- | --- |
| `nvim/lua/config` and `nvim/lua/plugins` | Lua settings and plugins |
| `zed/themes` and `opencode/themes` | JSON themes |
| `opencode/instructions` | Markdown files referenced in `opencode.json` |

Use letters, numbers, underscores and hyphens in new filenames. The
[discovery rules](../scripts/discovery.py) skip names such as `local.lua`
and `private.md`. Sync skips symlinks and never deletes files. Review
new scripts and instructions before sharing them.

Sync imports OpenCode subagents by name, model and description. New ones
start with read and search access. The orchestrator asks before delegating.
Edit permissions in the checkout if an agent needs additional tools.

OpenCode, Zed, T3 Code, Hex and Vesktop mix preferences with local
state. T3 sync includes [portable preferences](../scripts/t3.py) and shortcuts.
Provider accounts, project lists and history stay local. Sync copies [selected fields](../scripts/sync.py) from those files.
For example, OpenCode tabs and model choices sync. Permission rules and
MCP credentials stay out of the import. Fish universal variables, Git
identity, monitor layouts, AUR trust rules and machine-specific backup
settings stay local. That means `dots diff` can still list differences.

Before writing, sync checks for private data and runs Gitleaks on a temporary
copy. The desktop package list includes Gitleaks. On an older installation,
run `sudo pacman -Syu --needed gitleaks` if it is missing. Review the diff
before publishing. A scanner can miss personal information in scripts or notes.

## Recover a file

If you need to roll back the whole machine, take a system snapshot before
installing. The installer backs up files it replaces. Those copies won't
reverse package upgrades, service changes, the login shell or GSettings.

Each restore that writes home files creates a directory under
`~/.local/state/dots-backups/`. Open the latest `receipt.json` there and
find the path you want to recover.

- If `backup` contains a path, use `cp -a` to copy the saved file back to
  the location in `path`. Save any edits you've made since the restore first.
- If `backup` is `null`, the installer created the file. There's no earlier copy.

Look under `/var/lib/dots-backups/<timestamp>/` for system files. The
directory mirrors the original paths, including `etc/` and `usr/local/`.

If the restore stopped midway, check the receipt before retrying. Fix
the problem and preview the command again without `--apply`.

## Try a restore in an empty directory

This writes the desktop profile to a temporary directory. It leaves your
home files, packages and services alone.

```sh
preview=$(mktemp -d)
./restore.sh --home "$preview" --profile desktop --apply
ls -a "$preview"
```

## Edit the dotfiles

Copy only the settings you want to share. Replace personal home paths with
`@HOME@`. Keep credentials, account data and browser profiles out of the repo.

Install the [CI tools](../.github/workflows) once.

```sh
sudo pacman -Syu --needed git python python-gobject gtk4 ruff shellcheck fish lua gitleaks
```

After reviewing your changes, refresh the [manifest](../manifest.json) and
run the checks from the repo root.

```sh
python3 scripts/update-manifest.py --write
./scripts/check.sh
```

If you only changed the docs, run `./scripts/check.sh` without rewriting
the manifest.
