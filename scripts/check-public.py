#!/usr/bin/env python3
"""Catch accidentally copied private files, binaries and raw machine inventories."""

import json
import re
import sys
from pathlib import Path

import t3

ROOT = Path(__file__).resolve().parents[1]
PRIVATE_TREES = {
    "artifacts",
    "private",
    "inventories",
    "reference",
    "home/.cache",
    "home/.config/net.imput.helium",
    "home/.local/share/zed",
    "home/.ssh",
    "home/.gnupg",
    "home/.local/state",
    "home/.local/share/keyrings",
    "home/.local/share/opencode",
    "home/Pictures",
    "home/Documents",
    "home/.codex",
    "home/.claude",
    "home/.gemini",
    "home/.pi",
    "home/.grok",
    "home/.kimi",
}
PRIVATE_FILES = {
    "home/.claude.json",
    "home/.gitconfig",
    "home/.netrc",
    "home/.npmrc",
    "home/.config/git/local.conf",
    "home/.config/restic/password",
    "home/.config/restic/backup.env",
    "home/.config/gh/hosts.yml",
    "home/.config/opencode/service.json",
}
SECRET = re.compile(
    rb"-----BEGIN (?:OPENSSH |RSA |EC |DSA )?PRIVATE KEY-----|"
    rb"(?:gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|"
    rb"sk-(?:proj-|ant-)?[A-Za-z0-9_-]{30,}|AKIA[0-9A-Z]{16})"
)


def inspect(root):
    problems = []

    for path in root.rglob("*"):
        relative = path.relative_to(root)
        if any(part in {".git", "__pycache__", ".ruff_cache"} for part in relative.parts):
            continue

        name = str(relative)
        if any(name == prefix or name.startswith(prefix + "/") for prefix in PRIVATE_TREES):
            problems.append((name, "private/runtime directory"))
            continue

        if path.is_symlink():
            if path.readlink() != Path("/dev/null") and not path.resolve().is_relative_to(root):
                problems.append((name, "symlink points outside the public project"))
            continue

        if not path.is_file():
            continue

        if name.startswith("home/.t3/") and name not in {
            *("home/" + f for f in t3.FILES),
            "home/.t3/userdata/themes/kanagawa-dragon-rose-pine-dawn.json",
        }:
            problems.append((name, "unexpected T3 runtime file"))

        if name in PRIVATE_FILES or (
            path.name.startswith(".env") and not path.name.endswith(".example")
        ):
            problems.append((name, "private file"))

        if path.name.endswith((".tar.zst", ".pkg.tar.zst", ".zip", ".pem", ".key")):
            problems.append((name, "archive or key file"))

        # The bundled Solitude image is just under 6 MiB.
        limit = 6 if name == "extras/artwork/wallpaper/solitude.png" else 5
        if path.stat().st_size > limit * 1024 * 1024:
            problems.append((name, f"unexpected file over {limit} MiB; review separately"))
            continue

        check_contents(path, name, problems)

    return problems


def check_contents(path, name, problems):
    data = path.read_bytes()

    relative = name.removeprefix("home/")
    if relative in t3.FILES:
        try:
            settings = json.loads(data)
            if t3.portable(relative, settings) != settings:
                problems.append((name, "unexpected T3 preferences"))
        except ValueError:
            problems.append((name, "invalid T3 preferences"))

    if name == "home/.config/git/config" and re.search(rb"(?mi)^\s*\[\s*user\s*\]", data):
        problems.append((name, "Git identity belongs in the private local.conf override"))

    if data.startswith((b"\x7fELF", b"SQLite format 3", b"MZ")):
        problems.append((name, "application binary or database"))

    if SECRET.search(data):
        problems.append((name, "possible credential; value not printed"))


if __name__ == "__main__":
    issues = inspect(ROOT)

    for file, reason in issues:
        print(f"{file}: {reason}")

    if issues:
        sys.exit(1)

    print("Public-file checks passed. Also run Gitleaks before publishing.")
