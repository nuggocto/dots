"""Interactive Arch upgrades and read-only Waybar checks."""

import argparse
import difflib
import html
import json
import os
import re
import select
import shutil
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlencode, urlsplit
from urllib.request import urlopen

HOME = Path.home()
STATE = Path(os.getenv("XDG_STATE_HOME", HOME / ".local/state")) / "arch-update"
CACHE = Path(os.getenv("XDG_CACHE_HOME", HOME / ".cache"))
REFRESH = CACHE / "arch-update.refresh"
LOG = Path("/var/log/pacman.log")
LOCK = Path("/var/lib/pacman/db.lck")
NEWS = "https://archlinux.org/feeds/news/"
AUR = "https://aur.archlinux.org/"
GIB = 1024**3
LOCAL_PACKAGES = HOME / ".config/arch-update/local-packages"
TRUST = Path(__file__).resolve().parents[2] / "arch-update/trusted.json"
MISE = ("mise", "-C", "/")


def heading(title):
    if sys.stdout.isatty() and "NO_COLOR" not in os.environ:
        light = (HOME / ".config/themes/current").resolve().name == "rose-pine-dawn"
        rgb = "86;148;159" if light else "139;164;176"
        title = f"\033[1;38;2;{rgb}m{title}\033[0m"
    print(f"\n{title}", flush=True)


def yes(question):
    return input(f"{question} [y/N] ").strip().lower() in {"y", "yes"}


def clean(text):
    return "".join(c if c.isprintable() else " " for c in str(text))


def query(*args, ok=(0,), timeout=30):
    result = subprocess.run(args, capture_output=True, text=True, timeout=timeout)
    if result.returncode not in ok or (result.returncode and result.stderr.strip()):
        raise RuntimeError(f"{args[0]} failed ({result.returncode}) {clean(result.stderr)[:200]}")
    return result.stdout.strip()


def fetch(url):
    with urlopen(url, timeout=12) as response:
        return response.read()


def save(path, data):
    path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", dir=path.parent, delete=False) as stream:
        json.dump(data, stream, indent=2)
    os.replace(stream.name, path)


def packages(flag):
    return dict(
        line.split(maxsplit=1)
        for line in query("pacman", flag, ok=(0, 1) if flag == "-Qm" else (0,)).splitlines()
    )


def local_packages():
    if not LOCAL_PACKAGES.exists():
        return set()
    names = (line.partition("#")[0].strip() for line in LOCAL_PACKAGES.read_text().splitlines())
    return {name for name in names if name}


def repository_options(foreign, known):
    # Prefer the freshly synced checkupdates database, without refreshing pacman itself.
    default = Path(tempfile.gettempdir()) / f"checkup-db-{os.getuid()}"
    database = Path(os.getenv("CHECKUPDATES_DB", default))
    options = ["--dbpath", str(database)] if (database / "sync").is_dir() else []
    matches = {}
    candidates = {}
    for name in foreign:
        for suffix in ("-bin", "-git", ""):
            candidates.setdefault(name.removesuffix(suffix), set()).add(name)
    for row in query("pacman", "-Sl", *options).splitlines():
        repo, name, version, *extra = row.split()
        if repo not in {"core", "extra", "multilib"}:
            continue
        if name in known and extra and name not in foreign:
            matches[name] = f"previously on AUR · now in {repo}"
        for original in candidates.get(name, ()):
            matches[original] = f"review {repo}/{name} {version} · installed {foreign[original]}"
    return matches


def trusted_packages():
    return json.loads(TRUST.read_text()) if TRUST.exists() else {}


def source_info(text):
    """Match checksum entries to sources in the same architecture group."""
    groups = {}
    keys = set()
    for line in text.splitlines():
        field, sep, value = line.strip().partition(" = ")
        if field == "validpgpkeys":
            keys.add(value.upper())
        kind, _, arch = field.partition("_")
        if not sep or arch not in {"", "x86_64"}:
            continue
        if kind == "source" or kind.endswith("sums"):
            groups.setdefault(arch, {}).setdefault(kind, []).append(value)
    domains, signatures, warnings = set(), [], []
    for group in groups.values():
        sources = group.get("source", [])
        names = []
        for entry in sources:
            alias, _, url = entry.partition("::")
            parsed = urlsplit(url or entry)
            if parsed.hostname:
                domains.add(parsed.hostname)
            names.append(alias if url else Path(parsed.path).name)
        sums = [values for key, values in group.items() if key.endswith("sums")]
        for index, name in enumerate(names):
            suffix = Path(name).suffix.lower()
            if suffix in {".asc", ".sig", ".sign"} and name[: -len(suffix)] in names and keys:
                if Path(name).name != name or name[: -len(suffix)] in {"", ".", ".."}:
                    raise ValueError("Invalid signature filename")
                signatures.append((name, name[: -len(suffix)]))
            elif not any(index < len(values) and values[index] != "SKIP" for values in sums):
                warnings.append(f"Unchecked source · {name}")
    if not groups:
        raise ValueError("Missing source metadata")
    return dict(
        domains=sorted(domains), keys=sorted(keys), signatures=signatures, warnings=warnings
    )


def verify_signatures(info, folder):
    verified = []
    for sig, payload in info["signatures"]:
        paths = [folder / sig, folder / payload]
        if not all(path.is_file() and not path.is_symlink() for path in paths):
            print("Detached signature pending ·", clean(sig), "· check makepkg verification")
            continue
        status = query(
            "gpg",
            "--batch",
            "--no-auto-key-retrieve",
            "--status-fd",
            "1",
            "--verify",
            *paths,
            timeout=90,
        )
        valid = [
            line.split() for line in status.splitlines() if line.startswith("[GNUPG:] VALIDSIG ")
        ]
        if not any(row[2] in info["keys"] or row[-1] in info["keys"] for row in valid):
            raise ValueError("Detached signature did not match a declared fingerprint")
        print("Verified cached signature ·", clean(sig))
        verified.append(sig)
    return verified


def source_changes(item, info):
    name = item["Name"]
    old = trusted_packages().get(name)
    approved = STATE / "approved.json"
    if approved.exists():
        old = json.loads(approved.read_text()).get(name, old)
    current = dict(maintainer=item["Maintainer"], domains=info["domains"], keys=info["keys"])
    notes = list(info["warnings"])
    if old:
        for field in ("maintainer", "domains", "keys"):
            if old[field] != current[field]:
                notes.append(f"{field} changed · {old[field]} → {current[field]}")
        if old["keys"] and not info["signatures"]:
            notes.append("Expected detached signature missing")
    else:
        notes.append("No approved source baseline")
    return dict(previous=old, reviewed=current, notes=notes)


def record_approval(name, change):
    path = STATE / "approved.json"
    records = json.loads(path.read_text()) if path.exists() else {}
    records[name] = change["reviewed"]
    save(path, records)


def check_sources(item):
    # AUR RPC reports recipe edits even when the package version stays the same.
    key = [item["PackageBase"], item["Version"], item.get("LastModified")]
    path = CACHE / "arch-update" / "sources" / (item["Name"] + ".json")
    if path.exists():
        cached = json.loads(path.read_text())
        if cached["key"] == key and cached["until"] > time.time():
            return source_changes(item, cached["info"])["notes"]
    url = AUR + "cgit/aur.git/plain/.SRCINFO?" + urlencode({"h": item["PackageBase"]})
    info = source_info(fetch(url).decode())
    save(path, dict(key=key, until=time.time() + 7200, info=info))
    return source_changes(item, info)["notes"]


def github_tag(repo):
    path = CACHE / "arch-update" / (repo.replace("/", "_") + ".json")
    if path.exists():
        cached = json.loads(path.read_text())
        if cached["until"] > time.time():
            if "tag" not in cached:
                raise RuntimeError("GitHub retry pending")
            return cached["tag"]
    try:
        release = json.loads(fetch(f"https://api.github.com/repos/{repo}/releases/latest"))
        tag = release["tag_name"]
    except (OSError, ValueError, KeyError) as error:
        retry = time.time() + 1800
        if isinstance(error, HTTPError) and error.code in {403, 429}:
            reset = error.headers.get("X-RateLimit-Reset", "")
            if reset.isdigit():
                retry = max(retry, int(reset))
        if isinstance(error, HTTPError):
            error.close()
        save(path, dict(until=retry))
        raise
    save(path, dict(tag=tag, until=time.time() + 21600))
    return tag


def aur_info(recipes=None):
    installed = packages("-Qm")
    baseline = STATE / "maintainers.json"
    known = json.loads(baseline.read_text()) if baseline.exists() else {}
    initial_names = set(known)

    trusted = trusted_packages()
    for name, policy in trusted.items():
        known.setdefault(name, policy["maintainer"])
    local = local_packages().intersection(installed)
    names = sorted(installed.keys() - local)
    warnings = {name: "local build" for name in local}
    updates = {}
    for start in range(0, len(names), 80):
        batch = names[start : start + 80]
        url = AUR + "rpc/v5/info?" + urlencode({"arg[]": batch}, doseq=True)
        data = json.loads(fetch(url))
        if data.get("type") != "multiinfo":
            raise RuntimeError("AUR lookup failed")
        found = set()
        for item in data["results"]:
            name, owner = item["Name"], item["Maintainer"]
            if name not in batch:
                raise ValueError("Unexpected AUR package")
            found.add(name)
            if recipes is not None:
                recipes[name] = item
            old = known.setdefault(name, owner)
            flags = []
            if not owner:
                flags.append("orphaned")
            if item["OutOfDate"]:
                flags.append("flagged out of date")
            if old != owner:
                flags.append(f"maintainer changed from {old} to {owner}")
            if flags:
                warnings[name] = ", ".join(flags)
            version = item["Version"]
            if installed[name] != version and int(query("vercmp", version, installed[name])) > 0:
                updates[name] = item
        for name in set(batch) - found:
            warnings[name] = (
                "previously on AUR · now missing"
                if name in known
                else "unknown origin · no AUR entry"
            )
    for name in installed.keys() - trusted.keys():
        warnings[name] = "Unexpected foreign package · " + warnings.get(name, "not on trusted list")
    if not baseline.exists() or known.keys() - initial_names:
        save(baseline, known)
    return updates, warnings


def official():
    return query("checkupdates", ok=(0, 2), timeout=120).splitlines()


def security():
    return query("arch-audit", "-u", "-q").splitlines()


def mise_updates():
    if not shutil.which("mise"):
        return {}
    raw = query(*MISE, "outdated", "--global", "--bump", "--json", timeout=90)
    return json.loads(raw)


def mise_label(name, info):
    return f"{name} · {info.get('current') or 'not installed'} → {info['latest']}"


def upgrade_mise(report):
    heading("Mise · global development tools")
    updates = mise_updates()
    if not updates:
        print("No global Mise updates.")
        return
    for name, info in updates.items():
        print(clean(mise_label(name, info)))
    if not yes("Upgrade these global tools and update their version pins?"):
        report["skipped"].extend(updates)
        return
    status = subprocess.call([*MISE, "upgrade", "--global", "--bump", "--no-prune", "--", *updates])
    if status:
        report["failed"].append("Mise upgrade")
    remaining = mise_updates()
    report["mise"] = [name for name in updates if name not in remaining]
    report.setdefault("versions", []).extend(
        mise_label(name, updates[name]) for name in report["mise"]
    )


def upstream_release(item):
    # Compare stable GitHub tags only when the package uses comparable versions.
    match = re.fullmatch(r"https://github.com/([\w.-]+/[\w.-]+)/?", item.get("URL") or "")
    version = item["Version"].split(":")[-1].rsplit("-", 1)[0]
    if not match or not re.fullmatch(r"\d+(?:\.\d+){1,3}", version):
        return None
    repo = match[1].removesuffix(".git")
    tag = github_tag(repo).removeprefix("v")
    if re.fullmatch(r"\d+(?:\.\d+){1,3}", tag) and int(query("vercmp", tag, version)) > 0:
        return f"{item['Name']} · AUR {version} → upstream {tag}"
    return None


def release_checks(recipes):
    newer, unavailable = [], []

    with ThreadPoolExecutor(4) as pool:
        jobs = {name: pool.submit(upstream_release, item) for name, item in recipes.items()}

        for name, job in jobs.items():
            try:
                line = job.result()
                if line:
                    newer.append(line)
            except (OSError, ValueError, KeyError, RuntimeError, subprocess.TimeoutExpired):
                unavailable.append(name)
    return sorted(newer), sorted(unavailable)


def check():
    recipes = {}
    result = dict(
        official=[],
        aur={},
        warnings={},
        security=[],
        errors={},
        mise={},
        upstream=[],
        alternatives={},
    )

    with ThreadPoolExecutor(4) as pool:
        jobs = {
            key: pool.submit(fn)
            for key, fn in (
                ("official", official),
                ("aur", lambda: aur_info(recipes)),
                ("security", security),
                ("mise", mise_updates),
            )
        }

        for key, job in jobs.items():
            try:
                value = job.result()
                if key == "aur":
                    result["aur"], result["warnings"] = value
                else:
                    result[key] = value
            except Exception as error:
                result["errors"][key] = clean(error)

    try:
        baseline = STATE / "maintainers.json"
        known = json.loads(baseline.read_text()) if baseline.exists() else {}
        result["alternatives"] = repository_options(packages("-Qm"), known)
    except (OSError, RuntimeError, ValueError, subprocess.TimeoutExpired) as error:
        result["errors"]["repositories"] = clean(error)

    trusted = trusted_packages()

    with ThreadPoolExecutor(3) as pool:
        jobs = {
            name: pool.submit(check_sources, item)
            for name, item in recipes.items()
            if name in trusted
        }

        for name, job in jobs.items():
            try:
                notes = job.result()
            except (OSError, ValueError, KeyError) as error:
                notes = [f"Source check unavailable · {clean(error)}"]
            if notes:
                result["warnings"][name] = " · ".join(
                    filter(None, [result["warnings"].get(name), *notes])
                )

    result["upstream"], missing = release_checks(recipes)
    if missing:
        result["warnings"]["Upstream lookup unavailable"] = ", ".join(missing)
    return result


def details(data):
    lines = []
    for key, label in (
        ("official", "Official"),
        ("aur", "AUR"),
        ("mise", "Mise"),
        ("security", "Security fixes reported"),
        ("upstream", "Newer upstream releases · GitHub"),
        ("alternatives", "Official repository candidates"),
    ):
        if key == "alternatives" and "repositories" in data["errors"]:
            lines.append("Official candidates unavailable · " + data["errors"]["repositories"])
        elif key in data["errors"]:
            lines.append(f"{label} unavailable · {data['errors'][key]}")
        else:
            lines.append(f"{label} · {len(data[key])}")
            rows = data[key]
            if key == "mise":
                rows = [mise_label(name, item) for name, item in rows.items()]
            elif key == "alternatives":
                rows = [f"{name} · {note}" for name, note in rows.items()]
            lines.extend("  " + clean(row) for row in rows)
    lines.extend(clean(f"{name} · {note}") for name, note in sorted(data["warnings"].items()))
    return "\n".join(lines)


def widget(data):
    count = len(data["official"]) + len(data["aur"]) + len(data["mise"])
    fixes = len(data["security"])
    parts = []
    if count:
        parts.append(f"󰏖 {count}")
    if fixes:
        parts.append(f"󰒃 {fixes}")
    warning = bool(data["errors"] or data["warnings"])
    if warning:
        parts.append("󰀦")
    return {
        "text": "  ".join(parts),
        "tooltip": html.escape(details(data)),
        "class": "warning" if warning else "security" if fixes else "available",
    }


def thorn_check(**options):
    from thorn_status import run

    return run(CACHE, query, fetch, save, **options)


def watch():
    poller = select.poll()
    poller.register(sys.stdout, select.POLLERR | select.POLLHUP)
    while True:
        REFRESH.unlink(missing_ok=True)
        print(json.dumps({"text": "󰑐", "tooltip": "Checking for updates"}), flush=True)
        print(json.dumps(widget(check())), flush=True)
        deadline = time.monotonic() + 7200
        # The optional registry check must never break the package indicator.
        try:
            thorn_check(background=True)
        except (
            OSError,
            ValueError,
            RuntimeError,
            KeyError,
            TypeError,
            subprocess.TimeoutExpired,
        ) as error:
            print("Thorn check failed ·", clean(error), file=sys.stderr)
        while time.monotonic() < deadline and not REFRESH.exists():
            if poller.poll(2000):
                return


def snapshots():
    if not shutil.which("snapper"):
        return "Snapper unavailable"
    hooks = Path("/usr/share/libalpm/hooks/05-snap-pac-pre.hook").exists()
    status = "snap-pac hook installed" if hooks else "no snap-pac pre-hook found"
    try:
        rows = query(
            "snapper", "-c", "root", "list", "--columns", "number,date,description"
        ).splitlines()
        return status + "\n" + "\n".join(rows[-3:])
    except (RuntimeError, subprocess.TimeoutExpired):
        entries = [line.strip() for line in log_tail().splitlines() if "==> root:" in line]
        return (
            status
            + " · recent pacman log entries\n"
            + ("\n".join(entries[-2:]) or "No snapshot IDs found")
        )


def log_tail(offset=None):
    try:
        with LOG.open("rb") as stream:
            stream.seek(max(0, LOG.stat().st_size - 256000) if offset is None else offset)
            return stream.read().decode(errors="replace")
    except OSError:
        return ""


def resources():
    warnings = []
    for path in ("/", "/boot", "/home"):
        if os.path.ismount(path):
            free = shutil.disk_usage(path).free / GIB
            print(f"{path}  {free:.2f} GiB free")
            if free < (0.2 if path == "/boot" else 3):
                warnings.append(f"Low free space on {path}")
    for battery in Path("/sys/class/power_supply").glob("*/capacity"):
        try:
            status = (battery.parent / "status").read_text().strip()
            level = int(battery.read_text())
        except (OSError, ValueError):
            continue
        print(f"{battery.parent.name}  {level}% · {status}")
        if status == "Discharging" and level < 30:
            warnings.append("Low battery · connect power before upgrading")
    return warnings


def health():
    heading("󰒃  System checks")
    warnings = resources()
    print(snapshots())
    try:
        items = ET.fromstring(fetch(NEWS)).findall(".//item")
        print("Arch news reachable · review before upgrading")
        for index, item in enumerate(items):
            title = clean(item.findtext("title", ""))
            manual = re.search("intervention|action required|manual|breaking", title, re.I)
            if index < 3 or manual:
                print("!" if manual else "·", title, clean(item.findtext("link", "")))
    except (OSError, ET.ParseError, ValueError) as error:
        warnings.append(f"Could not reach Arch news · check connectivity · {clean(error)}")
    for warning in warnings:
        print("⚠", warning)
    if LOCK.exists():
        print("Pacman database locked. Wait for the active transaction to finish.")
        return False
    print("Pacman database unlocked")
    return True


def review(item):
    base = item["PackageBase"]
    if not re.fullmatch(r"[a-zA-Z0-9_+][a-zA-Z0-9_+.@-]*", base):
        raise ValueError("Invalid AUR package base")
    with tempfile.TemporaryDirectory() as folder:
        query("git", "clone", "--quiet", "--depth=1", AUR + base + ".git", folder)
        root = Path(folder)
        previous = CACHE / "yay" / base
        metadata = root / ".SRCINFO"
        if metadata.is_symlink() or not metadata.is_file() or metadata.stat().st_size > 1024 * 1024:
            raise ValueError("Missing or unsafe source metadata")
        info = source_info(metadata.read_text())
        change = source_changes(item, info)
        item["review"] = change
        change["commit"] = query("git", "-C", folder, "rev-parse", "HEAD")
        change["verified"] = verify_signatures(info, previous)
        if not (previous / "PKGBUILD").is_file():
            print("No cached recipe · showing new files in full")
        for path in sorted(root.rglob("*")):
            relative = path.relative_to(root)
            if ".git" in relative.parts or path.is_dir():
                continue
            if path.is_symlink() or path.stat().st_size > 1024 * 1024:
                raise ValueError("Review this package manually · large file or symlink")
            old = previous / relative
            before = old.read_text().splitlines() if old.is_file() and not old.is_symlink() else []
            after = path.read_text().splitlines()
            for line in difflib.unified_diff(
                before, after, "cached/" + str(relative), "incoming/" + str(relative), lineterm=""
            ):
                print(clean(line))
            if relative.name == ".SRCINFO":
                for line in after:
                    if re.match(r"\s*(source|\w+sums)(?:_\w+)? =", line):
                        print("·", clean(line))
            if before == after and relative.name == "PKGBUILD":
                print("Recipe matches Yay cache · installed revision unknown")
                print("\n".join(map(clean, after)))
    for note in change["notes"]:
        print("⚠", clean(note))
    if change["notes"] and not yes("Accept these source or maintainer changes for this build?"):
        return False
    return yes(f"Allow Yay to review and build {item['Name']}? Check its final diff too.")


def confirm_recipe(item, reviewed):
    folder = CACHE / "yay" / item["PackageBase"]
    if query("git", "-C", str(folder), "rev-parse", "HEAD") != reviewed["commit"]:
        raise ValueError("Yay fetched a different revision")
    query("git", "-C", str(folder), "diff", "--quiet", "HEAD", "--")
    info = source_info((folder / ".SRCINFO").read_text())
    reviewed["verified"] = verify_signatures(info, folder)
    if len(reviewed["verified"]) != len(info["signatures"]):
        raise ValueError("Detached signature unavailable after build")


def build(report):
    if not shutil.which("yay"):
        raise RuntimeError("Install Yay to build AUR packages")
    updates, warnings = aur_info()
    for name, note in sorted(warnings.items()):
        print(clean(f"{name} · {note}"))
    if not updates:
        print("No newer AUR versions found.")
    for name, item in sorted(updates.items()):
        heading(clean(f"{name} → {item['Version']} · {item['Maintainer'] or 'orphaned'}"))
        try:
            approved = review(item)
            if "review" in item:
                report.setdefault("reviews", {})[name] = dict(
                    item["review"], version=item["Version"], approved=approved
                )
        except (RuntimeError, OSError, ValueError, subprocess.TimeoutExpired) as error:
            if "review" in item:
                report.setdefault("reviews", {})[name] = dict(
                    item["review"], version=item["Version"], approved=False
                )
                report["reviews"][name]["notes"].append(clean(error))
            print("Review failed ·", clean(error))
            report["failed"].append(name)
            continue
        if not approved:
            report["skipped"].append(name)
            continue
        if LOCK.exists():
            raise RuntimeError("Pacman database locked")
        status = subprocess.call(
            [
                "yay",
                "-S",
                "--aur",
                "--needed",
                "--diffmenu",
                "--answerdiff",
                "All",
                "--confirm",
                name,
            ]
        )
        if status:
            report["failed"].append(name)
            continue
        if query("pacman", "-Q", name).split()[1] == item["Version"]:
            baseline = STATE / "maintainers.json"
            known = json.loads(baseline.read_text())
            if "review" in item:
                reviewed = report["reviews"][name]
                reviewed["installed"] = True
                try:
                    confirm_recipe(item, reviewed)
                except (OSError, ValueError, RuntimeError, subprocess.TimeoutExpired) as error:
                    reviewed["notes"].append("Installed but approval withheld · " + clean(error))
                    report["failed"].append(f"{name} post-install verification")
                    continue
                record_approval(name, reviewed)
            known[name] = item["Maintainer"]
            save(baseline, known)
        else:
            report["skipped"].append(name)


def summary(report):
    heading("󰏖  " + report["started"] + " · " + report["mode"])
    for key in ("official", "aur", "mise", "failed", "skipped", "snapshots"):
        values = report.get(key, [])
        print(f"{key.title()} · {len(values)}", clean(", ".join(values)))
    for version in report.get("versions", []):
        print("  ", clean(version))
    for name, reviewed in report.get("reviews", {}).items():
        for note in reviewed["notes"]:
            print(clean(f"{name} · {note}"))
    print(f"Duration · {report['seconds']}s")
    if report["reboot"]:
        print("Kernel upgraded · reboot recommended")


def history():
    for path in sorted(STATE.glob("run-*.json"), reverse=True):
        summary(json.loads(path.read_text()))
        print(path.with_suffix(".log"))
    if not any(STATE.glob("run-*.json")):
        print("No upgrades recorded yet.")


def finish(report, started, offset):
    log = log_tail(offset)
    changes = re.findall(r"\[ALPM\] upgraded (\S+) ", log)
    foreign = set(packages("-Qm")) if changes else set()
    versions = re.findall(
        r"\[ALPM\] ((?:upgraded|downgraded|installed|removed|reinstalled) [^\n]+)", log
    )
    report.setdefault("versions", []).extend(versions)
    report.update(
        official=sorted(set(changes) - foreign),
        aur=sorted(set(changes) & foreign),
        snapshots=re.findall(r"==> root: (\d+)", log),
        seconds=round(time.monotonic() - started),
        reboot=any(
            re.fullmatch(r"linux(?:-lts|-zen|-hardened|-rt|-rt-lts)?", name) for name in changes
        ),
    )
    path = STATE / datetime.now().strftime("run-%Y%m%d-%H%M%S-%f.json")
    save(path, report)
    path.with_suffix(".log").write_text(log)
    summary(report)
    REFRESH.touch()
    message = (
        f"{len(changes) + len(report.get('mise', []))} upgraded · {len(report['failed'])} failed"
    )
    if report["reboot"]:
        message += " · reboot recommended"
    if shutil.which("notify-send"):
        subprocess.call(["notify-send", "System update", message])
    while True:
        action = input("[l] View log   [r] Reboot   [q] Close  ").lower()
        if action == "l":
            print("\n".join(map(clean, log.splitlines())) or "No pacman log entries.")
        elif action == "r":
            if yes("Reboot now?"):
                subprocess.call(["systemctl", "reboot"])
                break
        else:
            break


def upgrade(mode):
    if not health():
        return 1
    if not yes(f"Continue with {mode} updates?"):
        return 0

    started = time.monotonic()
    report = dict(
        started=datetime.now().isoformat(timespec="seconds"), mode=mode, failed=[], skipped=[]
    )
    offset = LOG.stat().st_size
    status = 0

    try:
        if mode != "aur":
            heading("1  Official packages")
            status = subprocess.call(["sudo", "pacman", "-Syu"])
            if status:
                report["failed"].append("official transaction")

        if not status and mode != "official":
            heading("󰏖  AUR review")
            if mode == "all" and not shutil.which("yay"):
                print("Skipping AUR review · Yay is unavailable")
                report["skipped"].append("AUR review")
            else:
                build(report)

        if not status and mode == "all" and shutil.which("mise"):
            upgrade_mise(report)

        if not status:
            heading("Security fixes still reported")
            print(query("arch-audit", "-u") or "None reported")
    except (
        OSError,
        ValueError,
        RuntimeError,
        subprocess.TimeoutExpired,
        KeyboardInterrupt,
        EOFError,
    ) as error:
        report["failed"].append(clean(error) or "Interrupted")

    finish(report, started, offset)
    return status or int(bool(report["failed"]))


def maintenance():
    if LOCK.exists():
        raise RuntimeError("Pacman database locked")
    orphans = query("pacman", "-Qdtq", ok=(0, 1)).splitlines()
    print("Orphans ·", " ".join(orphans) or "none")
    if orphans and yes("Ask pacman to remove these packages?"):
        if subprocess.call(["sudo", "pacman", "-R", *orphans]):
            return 1
    preview = query("paccache", "-d", "-k3", "-v")
    print(preview)
    if "no candidate" not in preview.lower() and yes(
        "Remove older cached packages and keep three versions?"
    ):
        return subprocess.call(["sudo", "paccache", "-r", "-k3"])
    return 0


def parse_mode():
    parser = argparse.ArgumentParser(prog="update")
    group = parser.add_mutually_exclusive_group()
    for flag in (
        "check",
        "all",
        "official",
        "aur",
        "security",
        "clean",
        "history",
        "health",
        "thorn",
        "thorn-refresh",
        "watch",
        "refresh",
    ):
        names = ["--" + flag]
        if flag == "check":
            names.append("-c")
        group.add_argument(
            *names,
            dest="mode",
            action="store_const",
            const=flag,
            help=argparse.SUPPRESS if flag in ("refresh", "watch") else None,
        )

    return parser.parse_args().mode


def choose_update():
    resources()
    print(
        "\n  1  Update everything"
        "\n  2  Official packages"
        "\n  3  Review AUR updates"
        "\n  4  System maintenance"
        "\n  5  Update history"
        "\n  q  Quit"
    )

    choices = {"1": "all", "2": "official", "3": "aur", "4": "clean", "5": "history"}
    return choices.get(input("\nChoose  ").strip())


def main():
    mode = parse_mode()

    if mode in ("thorn", "thorn-refresh"):
        return thorn_check(refresh=mode == "thorn-refresh")

    if mode == "watch":
        return watch()

    if mode == "refresh":
        REFRESH.touch()
        return 0

    menu = mode is None

    if mode in (None, "check"):
        heading("󰏖  System update · checking packages and advisories…")
        data = check()
        print(details(data))
        if mode == "check":
            return int(bool(data["errors"]))

        mode = choose_update()
        if not mode:
            return 0

    if mode in ("all", "official", "aur"):
        return upgrade(mode)

    if mode == "clean":
        status = maintenance()
        if menu:
            input("Press Enter to close ")
        return status

    if mode == "health":
        return int(not health())

    if mode == "history":
        history()
        if menu:
            input("Press Enter to close ")

    if mode == "security":
        print(query("arch-audit") or "No advisories reported.")
    return 0


if __name__ == "__main__":
    os.umask(0o077)
    CACHE.mkdir(parents=True, exist_ok=True)
    try:
        sys.exit(main())
    except (
        OSError,
        RuntimeError,
        ValueError,
        subprocess.TimeoutExpired,
        EOFError,
        KeyboardInterrupt,
    ) as error:
        print("Update stopped ·", clean(error) or "Interrupted", file=sys.stderr)
        sys.exit(1)
