# Release notes

## 1.0.10 - 2026-12-24

Neovim now pins ten updated plugins, including LazyVim, nvim-treesitter,
nvim-lspconfig and rustaceanvim.

Fish loads completions from the installed Grok CLI the first time you
use tab completion for Grok in each shell session.

## 1.0.9 - 2026-12-23

The Arch installer now pins Cloudflare CLI (`npm:cf`) to 1.3.0.
The restore test checks that the install command includes the exact
version of every tool in the mise configuration.

## 1.0.8 - 2026-12-23

Neovim uses Arch’s `svelte-language-server` and installs the Svelte
Tree-sitter parser directly. It no longer looks for a Mason plugin for
the disabled `vtsls` server.

If you installed a second copy through Mason, check that
`/usr/bin/svelteserver` exists, then run `:MasonUninstall svelte-language-server`
in Neovim and restart it.

Updated the pins for nvim-treesitter, SchemaStore.nvim and rustaceanvim,
plus Oxlint 1.99.0 and Oxfmt 0.84.0.

## 1.0.7 - 2026-12-22

Neovim and Zed now run `blood lsp` using the compiler on your PATH.
Blood 0.0.19 provides hover information, go to definition, document and
workspace symbols, and folding ranges.

Open a project containing `workspace.blood` or `package.blood`. Neovim
prefers the workspace root. Zed starts the server after you trust the project.

The release includes the compiled Zed extension, its Rust source and
rebuild instructions.

## 1.0.6 - 2026-12-22

Blood 0.0.19 is available through the `dev` component. The installer checks
the installer script and archive against pinned SHA-256 hashes, then compiles
and runs the hello example on a new installation. Existing toolchains stay
in place.

- Neovim and Zed recognize and highlight `.blood` files. Both use four spaces
  for indentation and `//` for line comments.
- The shared Blood skill includes language references and 16 examples.
  Scripts that require a full compiler checkout stay upstream.
- Updated the Neovim pins for SchemaStore, grug-far and nvim-treesitter.

## 1.0.5 - 2026-12-22

Neovim now repairs missing Tree-sitter revision files before updating parsers.
After an update or restore, it checks that the installed parsers can load
their queries. This fixes a failed update that broke Vimscript and SQL highlighting.

- Updated Neovim plugins, OpenCode, T3 Code, Vesktop and shared skills.
- Removed the separate Claude setup and Gemini skill registry. The shared
  guides live in `~/.agents/skills`.
- Added five wallpapers, the ReGreet background and Kelou quotes.
- Updated the Helium launcher to handle a new profile and check the keyring
  before opening an existing profile.
- Added Codex and six checksum-verified CLI downloads. Updated the Mise
  versions for Air, PlanetScale and Cloudflare.
- Added optional groups for Docker, snapshots, databases, gaming, monitoring,
  Proton VPN, Japanese input and extra utilities.

## 1.0.3 - 2026-12-17

`dots sync` now discovers new skills in `~/.agents/skills/` and updates
their Markdown references. Preview the changes with `dots sync --only skills`.
Add `--apply` to copy them into the checkout.

- Added nine skills covering API design, architecture, concurrency,
  debugging, Linux, Lua, networking, performance and simplicity.
- Updated existing guides and added references for FastAPI and Odin.
- Fixed false alarms on phrases such as “password hashing” in skill docs.
  Sync still checks the rest of the line for credentials.

See [what gets copied](docs/maintenance.md#what-gets-copied) for details.
Review new files with `git status --short` before staging them.

## 1.0.2 - 2026-12-17

`dots sync` now finds new Neovim Lua settings and plugins, OpenCode and
Zed themes, and Markdown instructions referenced by OpenCode.

- Preview discoveries with `dots sync`. After `dots sync --apply`, use
  `git status --short` to find new files. Review them before staging.
- OpenCode includes a reviewer and a synthesizer. Delegation requires
  approval. Sync imports agent names, descriptions and models while keeping
  local permissions and MCP credentials out of the checkout.
- Updated the pinned versions of nvim-lspconfig, rustaceanvim and vim-dadbod-ui.

See [what gets copied](docs/maintenance.md#what-gets-copied) and the
[agent settings](docs/setup.md#coding-assistants). Pulling the release
leaves your live configuration unchanged.

## 1.0.1 - 2026-12-17

Preview changes from your home directory with `dots sync`. Run
`dots sync --apply` to copy portable settings into the checkout and update
the manifest. Review the result with `git diff`. Sync never commits or pushes.

- Use [component filters](docs/maintenance.md#sync-your-settings) to import
  selected settings. Sync checks for secrets and skips uncommitted edits
  by default. Existing installations need Gitleaks for this step.
- OpenCode uses vertical tabs and a DeepSeek Flash worker.
  The public defaults ask before shell commands, edits and delegation.
  MCP servers start disabled.
- Updated Neovim's pinned versions of Tokyo Night, nvim-lspconfig and SchemaStore.
- Split the health checks and updater menu into smaller functions.

**Upgrading from 1.0.0** — Pulling the changes leaves your live OpenCode
settings alone. Restoring OpenCode with `--apply` backs up and replaces
those files. Review the [new defaults](docs/setup.md#coding-assistants) first.

## 1.0.0 - 2026-12-16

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
