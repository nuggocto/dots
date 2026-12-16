"""Compare global Mise versions with Thorn's registry without running recipes."""

import fcntl
import json
import re
import shutil
import subprocess
import time
from datetime import datetime
from urllib.parse import urlsplit

WEEK = 7 * 24 * 3600
API = "https://api.github.com/repos/anomalyco"
REGISTRY = "https://raw.githubusercontent.com/anomalyco/thorn-packages"

# A name alone is ambiguous for cf, goose, atlas and other commands.
# Each entry lists possible registry names and accepted project homepages.
PROJECTS = {
    "air": ("air", "github.com/air-verse/air air-verse.github.io/air"),
    "aqua:jorgerojas26/lazysql": ("lazysql", "github.com/jorgerojas26/lazysql"),
    "aqua:oxc-project/oxc/oxfmt": ("oxfmt", "oxc.rs github.com/oxc-project/oxc"),
    "aqua:planetscale/cli": (
        "pscale planetscale-cli",
        "github.com/planetscale/cli planetscale.com",
    ),
    "aqua:pressly/goose": ("goose", "github.com/pressly/goose pressly.github.io/goose"),
    "atlas-community": ("atlas-community", "atlasgo.io github.com/ariga/atlas"),
    "checkov": ("checkov", "checkov.io github.com/bridgecrewio/checkov"),
    "grpcurl": ("grpcurl", "github.com/fullstorydev/grpcurl"),
    "k6": ("k6", "k6.io grafana.com/oss/k6 github.com/grafana/k6"),
    "npm:cf": ("cf cloudflare-cf", "github.com/cloudflare/cf developers.cloudflare.com/cf"),
    "oxlint": ("oxlint", "oxc.rs github.com/oxc-project/oxc"),
    "terraform": (
        "terraform",
        "developer.hashicorp.com/terraform terraform.io github.com/hashicorp/terraform",
    ),
    "terraform-docs": (
        "terraform-docs",
        "terraform-docs.io github.com/terraform-docs/terraform-docs",
    ),
}


def inventory(query):
    if not shutil.which("mise"):
        return {}
    tools = json.loads(query("mise", "-C", "/", "ls", "--global", "--json"))
    return {
        name: sorted({entry["version"] for entry in entries if entry.get("version")})
        for name, entries in tools.items()
    }


def matches_project(homepage, expected):
    url = urlsplit(homepage)
    if url.scheme != "https" or not url.hostname:
        return False
    project = url.hostname.removeprefix("www.") + url.path.rstrip("/").lower()
    return any(project == site or project.startswith(site + "/") for site in expected.split())


def compare(tools, fetch):
    tag = json.loads(fetch(f"{API}/thorn/releases/latest"))["tag_name"]
    tree = json.loads(fetch(f"{API}/thorn-packages/git/trees/HEAD?recursive=1"))
    commit = tree["sha"]
    if tree.get("truncated") or not re.fullmatch("[0-9a-f]{40}", commit):
        raise ValueError("Incomplete Thorn registry")
    indexes = {entry["path"] for entry in tree["tree"] if entry["path"].startswith(".index/")}
    if not indexes or not re.fullmatch(r"v?[0-9]+(?:\.[0-9]+)+", tag):
        raise ValueError("Unrecognized Thorn registry or release")
    found, missing = {}, {}
    for key, versions in tools.items():
        if key not in PROJECTS:
            missing[key] = "unknown project"
            continue
        aliases, sites = PROJECTS[key]
        name = aliases.split()[0]
        reason = "no recipe"
        for alias in aliases.split():
            for candidate in (alias, alias + "-bin"):
                index = f".index/{candidate}.json"
                if index not in indexes:
                    continue
                root = f"{REGISTRY}/{commit}"
                package = json.loads(fetch(f"{root}/{candidate}/package.json"))
                if not matches_project(package.get("homepage", ""), sites):
                    reason = "project unconfirmed"
                    continue
                available = json.loads(fetch(f"{root}/{index}"))["versions"]
                if not isinstance(available, list):
                    raise ValueError("Invalid Thorn version index")
                if versions and set(versions).issubset(available):
                    found[name] = f"{candidate} {', '.join(versions)}"
                    break
                reason = "version unavailable"
            if name in found:
                break
        if name not in found:
            missing[name] = reason
    return dict(
        release=tag, commit=commit, tools=tools, found=found, missing=missing, checked=time.time()
    )


def report(data):
    count = len(data["found"])
    total = len(data["tools"])
    checked = datetime.fromtimestamp(data["checked"]).strftime("%Y-%m-%d %H:%M")
    print(f"Thorn {data['release']} · checked {checked}")
    print(f"Registry matches  {count}/{total} ({count / total:.0%})")
    for value in data["found"].values():
        print(f"  {value}")
    for reason in sorted(set(data["missing"].values())):
        names = sorted(name for name, why in data["missing"].items() if why == reason)
        print(f"{reason.capitalize()}  {', '.join(names)}")
    if count == total:
        print("Test each tool in isolation before switching.")
    else:
        print("Keep Mise. Thorn doesn't cover all your versions.")
    print("Registry comparison only. No recipes were run.")


def run(cache, query, fetch, save, *, background=False, refresh=False):
    directory = cache / "arch-update"
    directory.mkdir(mode=0o700, parents=True, exist_ok=True)
    path = directory / "thorn.json"
    with (directory / "thorn.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        try:
            previous = json.loads(path.read_text())
        except (FileNotFoundError, json.JSONDecodeError):
            previous = None
        if background and previous and time.time() - previous["checked"] < WEEK:
            return 0
        tools = inventory(query)
        if not tools:
            if not background:
                print("No global Mise tools to compare.")
            return 0
        if (
            previous
            and tools == previous["tools"]
            and not refresh
            and time.time() - previous["checked"] < WEEK
        ):
            report(previous)
            return 0
        try:
            current = compare(tools, fetch)
        except (ValueError, OSError, KeyError, TypeError) as error:
            if not background:
                print(f"Thorn check unavailable · {error}")
                if previous:
                    print("Last successful comparison (stale)")
                    report(previous)
            return 1
        save(path, current)
        if not background:
            report(current)
        if previous and shutil.which("notify-send"):
            added = current["found"].keys() - previous["found"].keys()
            if added:
                subprocess.run(
                    ["notify-send", "New Thorn matches", ", ".join(sorted(added))], timeout=5
                )
        return 0
