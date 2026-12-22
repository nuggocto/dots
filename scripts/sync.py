"""Bring portable settings from a live home into the checkout."""

import hashlib
import json
import re
import runpy
import shutil
import subprocess
import tempfile
import tomllib
from pathlib import Path

import t3
from discovery import discover, instruction_files, sync_agents
from restore import ROOT, matches_prefix, parents_are_real, safe_relative

# These files record local state or control what the installer trusts.
LOCAL_ONLY = {
    ".config/arch-update/trusted.json",
    ".config/systemd/user/hex.service",
    ".config/autostart/hex.desktop",
    ".config/fish/fish_variables",
    ".config/git/config",
    ".config/hypr/monitors.lua",
    ".config/kwalletrc",
    ".config/mimeapps.list",
    ".config/pavucontrol.ini",
    ".config/restic/excludes",
    ".config/systemd/user/home-backup.service",
    ".config/user-dirs.dirs",
    ".local/bin/home-backup",
}

# Copy individual preferences where apps store account data alongside settings.
PREFERENCES = {
    ".config/opencode/cli.json": """
        animations theme.name theme.mode diffs.view diffs.wrap prompt.paste
        session.sidebar session.scrollbar session.thinking session.markdown
        session.verbosity tabs.mode tabs.layout tabs.indicators attention.notifications
    """,
    ".config/opencode/opencode.json": "model",
    ".config/zed/settings.json": """
        base_keymap vim_mode buffer_font_family buffer_font_size buffer_font_weight
        ui_font_family ui_font_size ui_font_weight agent_buffer_font_size agent_ui_font_size
        theme.mode theme.light theme.dark icon_theme.mode icon_theme.light icon_theme.dark
        project_panel.dock outline_panel.dock git_panel.dock collaboration_panel.dock
        terminal.font_family terminal.font_size
    """,
    ".local/share/hex/settings.json": "indicator_position double_tap_lock commands_enabled",
    ".config/vesktop/settings.json": "minimizeToTray nativeTitleBar enableSplashScreen hardwareVideoEncoding",
    ".config/vesktop/settings/settings.json": "frameless nativeTitleBar disableMinSize transparent useQuickCss disableBackgroundOptimization",
}

PRIVATE = re.compile(
    r"""(?ix)
    (?:password|passwd|secret|token|api[_-]?key|authorization|cookie|private[_-]?key)
    ["']?\s*(?:[:=]|\s)\s*\S
    | \b(?:https?|ssh)://[^/\s]+@
    | [\w.+-]+@[\w.-]+\.[a-z]{2,}
    | /(home|Users|run/media)/[^/\s]+
    """
)


# Keep checking the rest of the line, including assignments in documentation.
SKILL_PROSE = re.compile(
    r"\b(?:password hashing|authorization from|token (?:bytes|format))\b", re.I
)


def copy_preference(source, target, keys):
    """Follow an approved key path without importing its siblings."""
    key, *rest = keys
    value = source.get(key)

    if not rest:
        if type(value) in (str, bool, int, float):
            target[key] = value
        return

    group = target.get(key, {})
    if isinstance(value, dict) and isinstance(group, dict):
        copy_preference(value, group, rest)
        if group:
            target[key] = group


def preferences(name, original, live, home, additions):
    saved = json.loads(original)
    current = json.loads(live)

    if not isinstance(current, dict):
        raise ValueError("Expected a JSON settings object")

    for field in PREFERENCES[name].split():
        copy_preference(current, saved, field.split("."))

    if name == ".config/opencode/opencode.json":
        sync_agents(saved, current)

        for path in instruction_files(home, current.get("instructions", [])):
            additions.add(path)
            references = saved.setdefault("instructions", [])
            reference = "~/" + path
            if reference not in references:
                references.append(reference)

    if saved == json.loads(original):
        return original

    return json.dumps(saved, indent=2, ensure_ascii=False) + "\n"


def restore_battery(original, text):
    """Keep the laptop module when importing a desktop bar."""
    bar = json.loads(text)
    if not isinstance(bar, dict):
        raise ValueError("Expected a single Waybar config")

    modules = bar.get("modules-right")

    if not isinstance(modules, list):
        raise ValueError("Expected a Waybar modules-right list")

    order = json.loads(original)["modules-right"]
    if "battery" in modules or "battery" not in order:
        return text

    following = order[order.index("battery") + 1 :]
    anchor = next((name for name in following if name in modules), None)
    position = modules.index(anchor) if anchor else len(modules)
    modules.insert(position, "battery")

    return json.dumps(bar, indent=2, ensure_ascii=False) + "\n"


def portable(name, original, text, home, additions):
    """Undo the transformations made during a restore."""
    if name == ".config/hypr/hypridle.conf":
        suspend = (ROOT / "templates/laptop-suspend.conf").read_text()
        text = text.removesuffix(suspend)

    if name == ".config/waybar/config.jsonc":
        text = restore_battery(original, text)

    text = re.sub(re.escape(str(home)) + r"(?=/|$|[\s'\":])", "@HOME@", text)
    if name in t3.FILES:
        safe = t3.portable(name, json.loads(text))
        if safe == json.loads(original):
            return original
        return json.dumps(safe, indent=2, ensure_ascii=False) + "\n"

    if name in PREFERENCES:
        return preferences(name, original, text, home, additions)

    if name.endswith(".toml"):
        tomllib.loads(text)

    if not original and name.endswith(".json"):
        json.loads(text)
        return text

    if name.endswith((".json", ".jsonc")):
        try:
            saved = json.loads(original)
        except ValueError:
            # Preserve the syntax of files that already use JSON with comments.
            return text

        if saved == json.loads(text):
            return original

    return text


def normalized_lines(text):
    return [line.rstrip() for line in text.rstrip().splitlines()]


def candidate(home, name, original, additions):
    path = home / name
    parents_are_real(path, home)

    if path.is_symlink() or not path.is_file():
        return None

    if path.stat().st_size > 5 * 1024 * 1024:
        raise ValueError(f"Oversized file: {name}")

    data = path.read_bytes()
    if data == original and name != ".config/opencode/opencode.json":
        return None

    if not data or b"\0" in data:
        raise ValueError(f"Empty or binary file: {name}")

    before = original.decode()
    text = portable(name, before, data.decode(), home, additions)

    if name.endswith((".md", ".yml")):
        # Markdown allows two spaces or a backslash for a hard break.
        comparison = before.replace("\\\n", "  \n") if name.endswith(".md") else before
        if normalized_lines(text) == normalized_lines(comparison):
            return None

    if text == before:
        return None

    if name == ".config/gh/config.yml" and re.search(r"(?m)^hosts:", text):
        raise ValueError("GitHub account settings must stay local")

    added = set(text.splitlines()) - set(before.splitlines())
    if name.startswith(".agents/skills/") and name.endswith(".md"):
        added = {SKILL_PROSE.sub("", line) for line in added}

    if any(PRIVATE.search(line) for line in added):
        raise ValueError(f"Possible private setting in {name}. Review it locally.")

    return text.encode()


def scan(changes):
    """Check proposed files outside the checkout, before writing any of them."""
    if not shutil.which("gitleaks"):
        raise RuntimeError("Install gitleaks before syncing. No files copied.")

    with tempfile.TemporaryDirectory(prefix="dots-sync-") as directory:
        stage = Path(directory)

        for path, data in changes.items():
            copy = stage / path.relative_to(ROOT)
            copy.parent.mkdir(parents=True, exist_ok=True)
            copy.write_bytes(data)

        inspect = runpy.run_path(str(ROOT / "scripts/check-public.py"))["inspect"]
        issues = inspect(stage)
        if issues:
            name, reason = issues[0]
            raise ValueError(f"{name}: {reason}")

        result = subprocess.run(
            [
                "gitleaks",
                "dir",
                "--config",
                str(ROOT / ".gitleaks.toml"),
                "--redact",
                "--no-banner",
                ".",
            ],
            cwd=stage,
            capture_output=True,
            timeout=60,
        )
        if result.returncode:
            raise ValueError("Gitleaks did not pass. No files copied.")


def replace(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as stream:
        temp = Path(stream.name)
        try:
            stream.write(data)
            stream.flush()
            temp.chmod(path.stat().st_mode & 0o777 if path.exists() else 0o644)
            temp.replace(path)
        finally:
            temp.unlink(missing_ok=True)


def apply(changes, manifest):
    entries = manifest["entries"]
    known = {entry["path"]: entry for entry in entries}

    for path, data in changes.items():
        name = str(path.relative_to(ROOT))
        if name not in known:
            known[name] = {"path": name, "kind": "file", "sha256": "", "mode": 0o644}

        known[name]["sha256"] = hashlib.sha256(data).hexdigest()

    # Match update-manifest.py's directory order without collecting unrelated files.
    home = sorted(Path(name) for name in known if name.startswith("home/"))
    other = [entry for entry in entries if not entry["path"].startswith("home/")]
    manifest["entries"] = [known[str(path)] for path in home] + other

    changes[ROOT / "manifest.json"] = (json.dumps(manifest, indent=2) + "\n").encode()
    originals = {}

    try:
        for path, data in changes.items():
            originals[path] = path.read_bytes() if path.exists() else None
            replace(path, data)
    except BaseException:
        for path, data in reversed(originals.items()):
            if data is None:
                path.unlink(missing_ok=True)
            else:
                replace(path, data)
        raise


def edited_files():
    if not (ROOT / ".git").exists():
        return set()

    result = subprocess.run(
        ["git", "diff", "--name-only", "-z", "HEAD", "--", "home"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    untracked = subprocess.run(
        ["git", "ls-files", "--others", "-z", "--", "home"],
        cwd=ROOT,
        capture_output=True,
        text=True,
        check=True,
    )
    return set(result.stdout.split("\0")) | set(untracked.stdout.split("\0"))


def sync(args, manifest, catalog):
    home = args.home.resolve()
    if not home.is_dir() or home == Path("/"):
        raise ValueError("Choose an existing home directory")

    if (ROOT / "manifest.json").is_symlink():
        raise ValueError("Refusing to replace a symlinked manifest")

    selected = args.only or catalog
    prefixes = [prefix for key in selected for prefix in catalog[key]["home"]]
    edited = edited_files()
    changes = {}
    additions = set(discover(home, prefixes))
    known = {entry["path"] for entry in manifest["entries"]}

    for entry in manifest["entries"]:
        relative = safe_relative(entry["path"])
        if relative.parts[0] != "home" or entry["kind"] != "file":
            continue

        name = str(relative.relative_to("home"))
        if name in LOCAL_ONLY or not any(matches_prefix(name, p) for p in prefixes):
            continue

        target = ROOT / relative
        parents_are_real(target, ROOT)

        found = set()
        data = candidate(home, name, target.read_bytes(), found)
        if data is not None and entry["path"] in edited and not args.overwrite:
            print(f"KEEP   {relative} (uncommitted edits)")
            continue

        additions.update(found)
        if data is not None:
            changes[target] = data
            print(f"UPDATE {relative}")

    for name in sorted(additions):
        relative = Path("home") / name
        if str(relative) in known:
            continue

        target = ROOT / relative
        parents_are_real(target, ROOT)
        if target.is_symlink() or target.exists():
            raise ValueError(f"Unmanaged file already exists: {relative}")

        data = candidate(home, name, b"", set())
        if data is not None:
            changes[target] = data
            print(f"ADD    {relative}")

    if not changes:
        print("No eligible changes.")
        return 0

    scan(changes)
    count = len(changes)

    if not args.apply:
        print(f"Preview: {count} files. Add --apply to update the checkout.")
        return 0

    apply(changes, manifest)
    print(f"Updated {count} files and manifest.json. Review with git status and git diff.")
    return 0
