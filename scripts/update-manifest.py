#!/usr/bin/env python3
"""Refresh managed-file hashes after editing the public dotfiles."""

import argparse
import hashlib
import json
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANAGED = ("home", "system", "settings", "packages", "templates", "extras")

# Git tracks the executable bit only. Restore private modes even after a fresh clone.
PRIVATE_FILES = {
    "home/.config/fish/fish_variables",
    "home/.config/gh/config.yml",
    "home/.config/kwalletrc",
    "home/.config/opencode/cli.json",
    "home/.config/user-dirs.dirs",
    "home/.config/vesktop/settings/settings.json",
    "home/.config/zed/settings.json",
    "home/.config/zed/themes/kanagawa-dragon.json",
    "home/.local/share/hex/settings.json",
}


def install_mode(path: Path, relative: str) -> int:
    if relative in PRIVATE_FILES:
        return 0o600
    return 0o755 if path.stat().st_mode & 0o100 else 0o644


def build_manifest():
    entries = []

    for directory in MANAGED:
        for path in sorted((ROOT / directory).rglob("*")):
            if "__pycache__" in path.parts or path.suffix == ".pyc":
                continue

            relative = str(path.relative_to(ROOT))

            if path.is_symlink():
                target = os.readlink(path)
                if target != "/dev/null" and not (path.parent / target).resolve().is_relative_to(
                    ROOT
                ):
                    raise ValueError(f"Symlink leaves the project: {relative}")

                entries.append({"path": relative, "kind": "symlink", "target": target})

            elif path.is_file():
                with path.open("rb") as stream:
                    checksum = hashlib.file_digest(stream, "sha256").hexdigest()

                entries.append(
                    {
                        "path": relative,
                        "kind": "file",
                        "sha256": checksum,
                        "mode": install_mode(path, relative),
                    }
                )

    return {"version": 1, "architecture": "x86_64", "entries": entries}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write", action="store_true", help="Update manifest.json; default only checks"
    )
    args = parser.parse_args()

    data = json.dumps(build_manifest(), indent=2) + "\n"
    destination = ROOT / "manifest.json"

    if args.write:
        destination.write_text(data)
        print("Updated manifest.json")
    elif destination.read_text() != data:
        parser.exit(1, "Manifest is stale. Review your edits, then run this script with --write.\n")
    else:
        print("Manifest matches the managed files.")


if __name__ == "__main__":
    main()
