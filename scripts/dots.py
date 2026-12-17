"""Check your Arch setup and sync portable settings."""

import argparse
import getpass
import json
import os
import shutil
import stat
import subprocess
import tomllib
from pathlib import Path
from urllib.request import urlopen

from restore import ROOT, Restore, verify
from sync import sync


def difference(path, data, link, mode):
    if not path.is_symlink() and not path.exists():
        return "missing"
    if link is not None:
        if not path.is_symlink() or os.path.normpath(
            path.parent / path.readlink()
        ) != os.path.normpath(path.parent / link):
            return "link"
    elif path.is_symlink() or not path.is_file():
        return "type"
    elif path.read_bytes() != data:
        return "modified"
    elif stat.S_IMODE(path.stat().st_mode) != mode:
        return "mode"
    return None


class Comparison(Restore):
    """Reuse the installer's rendering, component selection and profile rules."""

    def install_home(self, relative, data=None, link=None, mode=0o644):
        try:
            reason = difference(self.home / relative, data, link, mode)
        except OSError:
            reason = "unreadable"
        if reason:
            self.changes.append((reason, str(relative)))

    def compare(self):
        self.changes = []
        self.files()
        return self.changes


def query(*args):
    try:
        result = subprocess.run(args, capture_output=True, text=True, timeout=20)
    except (OSError, subprocess.TimeoutExpired):
        return None
    return result.stdout.strip() if result.returncode == 0 else None


def owners(names):
    from urllib.parse import urlencode

    url = "https://aur.archlinux.org/rpc/v5/info?" + urlencode({"arg[]": sorted(names)}, doseq=True)
    with urlopen(url, timeout=12) as response:
        records = json.load(response)
    return {entry["Name"]: entry["Maintainer"] for entry in records["results"]}


def doctor(home, offline):
    failed = []

    def check(label, ok, detail="", *, optional=False):
        if not ok and not optional:
            failed.append(label)
        status = "OK" if ok else "SKIP" if optional else "CHECK"
        print(f"{status:5} {label} {detail}".rstrip())

    for name in ("Hyprland", "waybar", "ghostty", "fish", "zeditor", "nvim", "mise", "pacman"):
        check(name, shutil.which(name) is not None)

    check("Hyprland session", query("hyprctl", "version") is not None)
    check("Waybar running", query("pgrep", "-u", str(os.getuid()), "-x", "waybar") is not None)
    check(
        "OpenMono Nerd",
        "OpenMono Nerd" in (query("fc-match", "-f", "%{family}", "OpenMono Nerd") or ""),
    )

    for name in ("EDITOR", "VISUAL"):
        check(name, os.environ.get(name) == str(home / ".local/bin/zed-wait"))
    check("Local commands on PATH", str(home / ".local/bin") in os.get_exec_path())

    check("Pacman database", query("pacman", "-Dk") is not None)
    check(
        "Package files",
        query("pacman", "-Qk", "hyprland", "waybar", "neovim", "zed", "mise") is not None,
    )

    for service in ("snapper-timeline.timer", "snapper-cleanup.timer"):
        check(service, query("systemctl", "is-active", service) == "active", optional=True)
    check(
        "Home backup timer",
        query("systemctl", "--user", "is-active", "home-backup.timer") == "active",
        optional=True,
    )

    check_mise(check)
    check_links(check, home)
    check_foreign_packages(check, offline)

    return int(bool(failed))


def check_mise(check):
    data = query("mise", "-C", "/", "ls", "--global", "--json")
    if not data:
        check("Global Mise tools", False)
        return

    tools = json.loads(data)
    config = ROOT / "home/.config/mise"
    pins = {}

    for path in [config / "config.toml", *sorted(config.glob("conf.d/*.toml"))]:
        pins.update(tomllib.loads(path.read_text())["tools"])

    missing = []
    for name, pin in pins.items():
        versions = tools.get(name, [])
        if not any(
            v.get("installed") and v.get("active") and v.get("version") == pin for v in versions
        ):
            missing.append(f"{name}@{pin}")

    detail = "missing or inactive: " + ", ".join(missing) if missing else f"{len(pins)} pinned"
    check("Global Mise tools", bool(pins) and not missing, detail)


def check_links(check, home):
    manifest = json.loads((ROOT / "manifest.json").read_text())
    broken = []

    for entry in manifest["entries"]:
        if entry["kind"] == "symlink" and entry["path"].startswith("home/"):
            path = home / entry["path"][5:]
            if not path.is_symlink() or not path.exists():
                broken.append(entry["path"][5:])
    check("Managed symlinks", not broken, ", ".join(broken))


def check_foreign_packages(check, offline):
    trusted = json.loads((ROOT / "home/.config/arch-update/trusted.json").read_text())
    foreign = query("pacman", "-Qmq")
    if foreign is None:
        check("Foreign package inventory", False)
        return

    names = set(foreign.splitlines())
    extra = names - trusted.keys()
    check("Foreign packages", not extra, ", ".join(sorted(extra)) or str(len(names)))

    if offline:
        print("SKIP  AUR maintainer lookup")
        return

    known = names & trusted.keys()
    if not known:
        return

    try:
        current = owners(known)
    except (OSError, KeyError, ValueError):
        check("AUR maintainers", False, "unavailable")
        return

    changed = [name for name in sorted(known) if current.get(name) != trusted[name]["maintainer"]]
    check("AUR maintainers", not changed, ", ".join(changed))


def main():
    parser = argparse.ArgumentParser(prog="dots", description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)

    health = commands.add_parser("doctor", help="Check the full desktop setup")
    health.add_argument("--offline", action="store_true", help="Skip AUR requests")

    compare = commands.add_parser(
        "diff", help="List changed home paths without printing their contents"
    )

    capture = commands.add_parser("sync", help="Preview portable changes from your home directory")
    capture.add_argument(
        "--overwrite", action="store_true", help="Include files with uncommitted edits"
    )
    capture.add_argument("--apply", action="store_true", help="Update the checkout and manifest")

    catalog = json.loads((ROOT / "settings/components.json").read_text())
    for command in (compare, capture):
        command.add_argument("--only", action="append", choices=catalog)
        command.add_argument("--home", type=Path, default=Path.home())

    compare.add_argument("--profile", choices=["auto", "desktop", "laptop"], default="auto")
    compare.add_argument("--hardware", choices=["auto", "source"], default="auto")

    args = parser.parse_args()
    manifest = json.loads((ROOT / "manifest.json").read_text())
    verify(manifest)

    if args.command == "sync":
        return sync(args, manifest, catalog)

    if args.command == "doctor":
        return doctor(Path.home(), args.offline)

    args.user = getpass.getuser()
    args.apply = False

    changes = Comparison(args, manifest).compare()
    for reason, path in changes:
        print(f"{reason:11} ~/{path}")

    print(f"{len(changes)} differences")
    return int(bool(changes))


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as error:
        raise SystemExit(f"Check failed · {error}") from None
