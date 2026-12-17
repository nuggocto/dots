"""Discover portable files in known config directories and filter OpenCode settings."""

import re
from pathlib import Path

from restore import matches_prefix, parents_are_real

# Never walk the entire config tree. Neighbouring files can hold session credentials.
FOLDERS = {
    ".config/nvim/lua/config": ".lua",
    ".config/nvim/lua/plugins": ".lua",
    ".config/opencode/themes": ".json",
    ".config/zed/themes": ".json",
}

INSTRUCTIONS = ".config/opencode/instructions"
PRIVATE_NAME = re.compile(r"(^|[-_.])(local|secrets?|private|credentials|tokens?)([-_.]|$)", re.I)


def public_name(name):
    return re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9_-]*", name) and not PRIVATE_NAME.search(name)


def skill_files(home):
    """Only discover documentation in real skill directories."""
    root = home / ".agents/skills"
    parents_are_real(root, home)
    if root.is_symlink() or not root.is_dir():
        return

    for folder in sorted(root.iterdir()):
        if folder.is_symlink() or not folder.is_dir() or not public_name(folder.name):
            continue

        guide = folder / "SKILL.md"
        if guide.is_symlink() or not guide.is_file():
            continue

        yield str(guide.relative_to(home))

        for filename in ("LICENSE", "LICENSE.md", "LICENSE.txt", "NOTICE", "NOTICE.md"):
            path = folder / filename
            if not path.is_symlink() and path.is_file():
                yield str(path.relative_to(home))

        references = folder / "references"
        if references.is_symlink() or not references.is_dir():
            continue

        for path in sorted(references.glob("*.md")):
            if public_name(path.stem) and not path.is_symlink() and path.is_file():
                yield str(path.relative_to(home))


def discover(home, prefixes):
    if any(matches_prefix(".agents/skills", prefix) for prefix in prefixes):
        yield from skill_files(home)

    for folder, suffix in FOLDERS.items():
        if not any(matches_prefix(folder, prefix) for prefix in prefixes):
            continue

        directory = home / folder
        parents_are_real(directory, home)
        if directory.is_symlink() or not directory.is_dir():
            continue

        for path in sorted(directory.glob("*" + suffix)):
            if public_name(path.stem) and not path.is_symlink() and path.is_file():
                yield str(path.relative_to(home))


def instruction_files(home, references):
    """Only import Markdown that OpenCode actually loads from its instructions folder."""
    if not isinstance(references, list):
        raise ValueError("Expected a list of OpenCode instruction paths")

    for reference in references:
        if not isinstance(reference, str):
            continue

        name = reference.removeprefix("~/").removeprefix("@HOME@/")
        path = Path(name)
        if str(path.parent) != INSTRUCTIONS or path.suffix != ".md":
            continue

        if not public_name(path.stem):
            continue

        source = home / path
        parents_are_real(source, home)
        if not source.is_symlink() and source.is_file():
            yield str(path)


def new_subagent():
    # Build permissions from public defaults. Never inherit a local allow list.
    return {
        "mode": "subagent",
        "permissions": [
            {"action": "*", "resource": "*", "effect": "deny"},
            {"action": "read", "resource": "*", "effect": "allow"},
            {"action": "read", "resource": "*.env", "effect": "deny"},
            {"action": "read", "resource": "*.env.*", "effect": "deny"},
            {"action": "glob", "resource": "*", "effect": "allow"},
            {"action": "grep", "resource": "*", "effect": "allow"},
        ],
    }


def sync_agents(saved, current):
    agents = saved["agents"]
    delegation = agents["orchestrator"]["permissions"]

    local = current.get("agents", {})
    if not isinstance(local, dict):
        raise ValueError("Expected an OpenCode agents object")

    for name, source in local.items():
        if not public_name(name) or not isinstance(source, dict):
            continue

        if name not in agents:
            if (
                source.get("mode") != "subagent"
                or not isinstance(source.get("model"), str)
                or not source["model"].strip()
            ):
                continue

            agents[name] = new_subagent()
            delegation.append({"action": "subagent", "resource": name, "effect": "ask"})

        for key in ("model", "description"):
            value = source.get(key)
            if isinstance(value, str) and value.strip():
                agents[name][key] = value
