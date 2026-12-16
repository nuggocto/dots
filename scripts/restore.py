#!/usr/bin/env python3
"""Install Arch dotfiles and optional packages. No changes without --apply."""

import argparse
import hashlib
import json
import os
import platform
import re
import shlex
import shutil
import subprocess
import sys
import tempfile
import tomllib
import zipfile
from datetime import UTC, datetime
from pathlib import Path, PurePosixPath
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
FONT_URL = "https://github.com/anomalyco/openmono/releases/download/v1.002/OpenMonoAll.zip"
FONT_SHA256 = "7e2d83fd685043fc03f1d73791f0aa8ba3c481d11e31377014f9c8f27e8c3a0e"
FONT_DIR = Path("/usr/local/share/fonts/OpenMonoNerd")
FONT_STYLES = (
    "Regular",
    "Italic",
    "Medium",
    "MediumItalic",
    "SemiBold",
    "SemiBoldItalic",
    "Bold",
    "BoldItalic",
)

SAFE_SERVICES = [
    "NetworkManager.service",
    "bluetooth.service",
    "power-profiles-daemon.service",
    "systemd-timesyncd.service",
    "nftables.service",
    "paccache.timer",
    "greetd.service",
]
USER_SERVICES = [
    "hokum.service",
    "hypridle.service",
    "wireplumber.service",
    "xdg-user-dirs.service",
    "gnome-keyring-daemon.socket",
    "p11-kit-server.socket",
    "pipewire-pulse.socket",
    "pipewire.socket",
]
DEFAULT_COMPONENTS = ("desktop", "nvim", "opencode", "zed", "agents", "sql", "dev", "apps")
DATABASE_SERVERS = {"postgresql", "mariadb", "valkey", "redis", "mysql", "mongodb", "mongodb-bin"}


def read_attribute(path: Path) -> str:
    """A device may disappear while we walk sysfs."""
    try:
        return path.read_text().strip()
    except OSError:
        return ""


def has_battery(supplies: Path = Path("/sys/class/power_supply")) -> bool:
    return any(
        read_attribute(device / "type") == "Battery"
        and read_attribute(device / "scope") != "Device"
        for device in supplies.glob("*")
    )


def hardware_packages(pci: Path = Path("/sys/bus/pci/devices")) -> set[str]:
    packages = {"mesa"}
    cpu = Path("/proc/cpuinfo").read_text()
    if "GenuineIntel" in cpu:
        packages.add("intel-ucode")
    elif "AuthenticAMD" in cpu:
        packages.add("amd-ucode")

    # Include every display controller on hybrid graphics systems.
    for device in pci.glob("*"):
        if not read_attribute(device / "class").startswith("0x03"):
            continue
        vendor = read_attribute(device / "vendor")
        if vendor == "0x8086":
            packages.add("vulkan-intel")
        elif vendor == "0x1002":
            packages.add("vulkan-radeon")
        elif vendor == "0x10de":
            print("NVIDIA detected. Configure the driver for your GPU and kernel separately.")
    return packages


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def safe_relative(value):
    path = PurePosixPath(value)
    if path.is_absolute() or ".." in path.parts or not path.parts:
        raise ValueError(f"Unsafe relative path: {value!r}")
    return Path(path)


def parents_are_real(path, boundary):
    """Do not let an existing parent symlink redirect a restore out of its root."""
    parent = path.parent
    while parent != boundary:
        if parent == parent.parent:
            raise ValueError(f"Destination escapes root: {path}")
        if parent.is_symlink():
            raise ValueError(f"Refusing symlink parent {parent}; restore it manually")
        parent = parent.parent


def render(data, target_home, target_user):
    if b"\0" in data:
        return data
    try:
        text = data.decode("utf-8")
    except UnicodeDecodeError:
        return data
    text = text.replace("@HOME@", str(target_home))
    text = text.replace("@USER@", target_user)
    return text.encode("utf-8")


def resolve_components(catalog, requested):
    selected = set()
    pending = list(requested)
    while pending:
        name = pending.pop()
        if name not in catalog:
            raise ValueError(f"Unknown component: {name}")
        if name in selected:
            continue
        selected.add(name)
        pending.extend(catalog[name].get("requires", []))
    return selected


def matches_prefix(path, prefix):
    return path == prefix or path.startswith(prefix + "/")


class Restore:
    def __init__(self, args, manifest):
        self.args = args
        self.manifest = manifest
        self.home = args.home.absolute()
        self.profile = args.profile
        if self.profile == "auto":
            self.profile = "laptop" if has_battery() else "desktop"
        self.timestamp = datetime.now(UTC).strftime("%Y%m%dT%H%M%S.%fZ")
        self.backup = self.home / ".local/state/dots-backups" / self.timestamp
        self.written = []
        self.catalog = json.loads((ROOT / "settings/components.json").read_text())
        self.selected = resolve_components(
            self.catalog, getattr(args, "only", None) or DEFAULT_COMPONENTS
        )

    def wants_file(self, relative):
        return any(
            matches_prefix(relative, prefix)
            for name in self.selected
            for prefix in self.catalog[name].get("home", [])
        )

    def package_names(self, source):
        names = set()
        for component in self.selected:
            path = ROOT / "packages" / f"{component}.{source}.txt"
            if path.is_file():
                names.update(
                    line.strip()
                    for line in path.read_text().splitlines()
                    if line.strip() and not line.lstrip().startswith("#")
                )
        if any(not re.fullmatch(r"[a-zA-Z0-9@._+:-]+", name) for name in names):
            raise ValueError("Invalid package name in a component package list")
        if names & DATABASE_SERVERS:
            raise ValueError("Database server packages do not belong in the dotfiles setup")
        return sorted(names)

    def run_command(self, command, timeout=7200):
        print("+ " + shlex.join(map(str, command)), flush=True)
        if self.args.apply:
            subprocess.run(list(map(str, command)), check=True, timeout=timeout)

    def packages(self):
        names = self.package_names("arch")
        if "desktop" in self.selected:
            names = sorted(set(names) | hardware_packages())
        if not names:
            print("No Arch packages required by the selected components.")
            return
        print(f"Install {len(names)} Arch packages for: {', '.join(sorted(self.selected))}.")
        needs_multilib = any(name.startswith("lib32-") or name == "steam" for name in names)
        if needs_multilib:
            print("Enable [multilib] in /etc/pacman.conf for the selected 32-bit packages.")
        if self.args.apply and needs_multilib:
            repos = subprocess.run(
                ["pacman-conf", "--repo-list"], capture_output=True, text=True, check=True
            ).stdout.splitlines()
            if "multilib" not in repos:
                raise RuntimeError(
                    "Enable [multilib] in /etc/pacman.conf first (see README). No package changes made."
                )
        # Never use -Sy without a full upgrade.
        self.run_command(["sudo", "pacman", "-Syu", "--needed", *names])

        if self.selected & {"theme", "nvim", "zed"}:
            self.openmono()

    def openmono(self):
        print(
            "Verify OpenMono Nerd 1.002 and install eight system fonts for ReGreet and applications."
        )
        if not self.args.apply:
            return

        with tempfile.TemporaryDirectory(prefix="dots-fonts-") as folder:
            stage = Path(folder)
            archive = stage / "OpenMonoAll.zip"
            local = self.home / "Downloads/OpenMonoAll.zip"
            if local.is_file() and digest(local) == FONT_SHA256:
                shutil.copyfile(local, archive)
            else:
                with urlopen(FONT_URL, timeout=90) as response, archive.open("wb") as stream:
                    shutil.copyfileobj(response, stream)
            if digest(archive) != FONT_SHA256:
                raise ValueError("OpenMono archive checksum mismatch")

            parents_are_real(FONT_DIR / "font.ttf", Path("/"))
            changes = []
            with zipfile.ZipFile(archive) as fonts:
                for style in FONT_STYLES:
                    name = f"OpenMonoNerd-{style}.ttf"
                    source = stage / name
                    source.write_bytes(fonts.read(f"OpenMonoNerd-1.002/ttf/{name}"))
                    target = FONT_DIR / name
                    if target.is_symlink() or (target.exists() and not target.is_file()):
                        raise ValueError(f"Unexpected font destination {target}")
                    if not target.exists() or digest(target) != digest(source):
                        changes.append((source, target))
            for source, target in changes:
                if target.exists():
                    backup = (
                        Path("/var/lib/dots-backups") / self.timestamp / target.relative_to("/")
                    )
                    self.run_command(["sudo", "install", "-D", "-m", "644", target, backup])
                self.run_command(["sudo", "install", "-D", "-m", "644", source, target])
            if changes:
                self.run_command(["sudo", "fc-cache", "-f", FONT_DIR])

    def aur(self):
        names = self.package_names("aur")
        names = [name for name in names if name != "yay"]
        if any(not re.fullmatch(r"[a-zA-Z0-9@._+:-]+", name) for name in names):
            raise ValueError("Invalid foreign package name")
        if not names:
            print("No AUR packages required by the selected components.")
            return
        if not shutil.which("yay"):
            print(
                "Bootstrap yay from AUR; makepkg runs as your user, never root. Review the recipe."
            )
            self.run_command(["sudo", "pacman", "-S", "--needed", "base-devel", "git", "less"])
            if self.args.apply:
                with tempfile.TemporaryDirectory(prefix="dots-yay-") as temp:
                    build = Path(temp) / "yay"
                    self.run_command(["git", "clone", "https://aur.archlinux.org/yay.git", build])
                    subprocess.run(["less", "PKGBUILD"], cwd=build, check=True)
                    subprocess.run(["makepkg", "-si"], cwd=build, check=True, timeout=1800)
        self.run_command(
            ["yay", "-S", "--needed", "--diffmenu", "--answerdiff", "All", "--confirm", *names]
        )

    def backup_existing(self, target):
        if target.exists() or target.is_symlink():
            relative = target.relative_to(self.home)
            destination = self.backup / "home" / relative
            parents_are_real(destination, self.home)
            self.backup.mkdir(mode=0o700, parents=True, exist_ok=True)
            destination.parent.mkdir(parents=True, exist_ok=True)
            target.rename(destination)
            self.written.append({"path": str(target), "backup": str(destination)})
        else:
            self.written.append({"path": str(target), "backup": None})

    def install_home(self, relative, data=None, link=None, mode=0o644):
        relative = safe_relative(str(relative))
        target = self.home / relative
        parents_are_real(target, self.home)
        if link is not None:
            if target.is_symlink() and os.readlink(target) == link:
                return
        elif (
            target.is_file()
            and not target.is_symlink()
            and target.read_bytes() == data
            and (target.stat().st_mode & 0o777) == mode
        ):
            return
        if not self.args.apply:
            print(f"{'LINK' if link is not None else 'WRITE'} ~/{relative}")
            return
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.is_dir() and not target.is_symlink():
            raise ValueError(f"Refusing to replace a directory with a file/link: {target}")
        if link is not None:
            self.backup_existing(target)
            target.symlink_to(link)
            return

        # Finish writing before moving the original out of the way.
        with tempfile.NamedTemporaryFile(
            dir=target.parent, delete=False, prefix=".dots-"
        ) as stream:
            temp = Path(stream.name)
            try:
                stream.write(data)
                stream.flush()
                temp.chmod(mode)
                self.backup_existing(target)
                temp.replace(target)
            finally:
                temp.unlink(missing_ok=True)

    def desktop_file(self, relative: Path, data: bytes) -> bytes:
        if relative == Path(".config/hypr/monitors.lua") and self.args.hardware == "auto":
            return (ROOT / "templates/monitors-auto.lua").read_bytes()

        if relative == Path(".config/hypr/hypridle.conf") and self.profile == "laptop":
            return data + (ROOT / "templates/laptop-suspend.conf").read_bytes()

        if relative == Path(".config/waybar/config.jsonc") and self.profile == "desktop":
            bar = json.loads(data)
            bar["modules-right"].remove("battery")
            return (json.dumps(bar, indent=2) + "\n").encode()
        return data

    def files(self):
        for entry in self.manifest["entries"]:
            rel = safe_relative(entry["path"])
            if rel.parts[0] != "home":
                continue
            target_rel = Path(*rel.parts[1:])
            if not self.wants_file(str(target_rel)):
                continue
            if target_rel == Path(".t3/userdata/settings.json"):
                # Seed the appearance on first install. T3 Code owns this file after launch.
                target = self.home / target_rel
                if target.exists() or target.is_symlink():
                    continue
            if entry["kind"] == "symlink":
                self.install_home(target_rel, link=entry["target"])
                continue

            data = (ROOT / rel).read_bytes()
            if "desktop" in self.selected:
                data = self.desktop_file(target_rel, data)
            data = render(data, self.home, self.args.user)
            self.install_home(target_rel, data=data, mode=entry.get("mode", 0o644))
        if "apps" in self.selected:
            fonts = ROOT / "settings/t3-fonts.json"
            client = Path(".t3/userdata/client-settings.json")
            target = self.home / client
            if fonts.is_file() and not target.exists() and not target.is_symlink():
                self.install_home(client, data=fonts.read_bytes(), mode=0o600)

        if "agents" in self.selected:
            for skill in sorted((ROOT / "home/.agents/skills").iterdir()):
                if (skill / "SKILL.md").is_file():
                    relative = Path(".claude/skills") / skill.name
                    target = self.home / relative
                    if target.is_dir() and not target.is_symlink():
                        print(f"KEEP existing skill directory ~/{relative}")
                        continue
                    self.install_home(
                        relative,
                        link=f"../../.agents/skills/{skill.name}",
                    )
            self.merge_claude_mcp()
        if "desktop" in self.selected:
            if self.home == Path.home() and (ROOT / "dots").is_file():
                self.install_home(Path(".local/bin/dots"), link=str(ROOT / "dots"))
            directory = self.home / "Pictures/wallpaper"
            parents_are_real(directory, self.home)
            if not directory.exists():
                print("CREATE ~/Pictures/wallpaper (add images for the wallpaper picker)")
                if self.args.apply:
                    directory.mkdir(parents=True, exist_ok=True)

    def merge_claude_mcp(self):
        source = ROOT / "settings/claude-mcp.json"
        if not source.exists():
            return
        config = self.home / ".claude.json"
        data = json.loads(config.read_text()) if config.is_file() else {}
        servers = json.loads(render(source.read_bytes(), self.home, self.args.user)).get(
            "mcpServers", {}
        )
        data.setdefault("mcpServers", {}).update(servers)
        self.install_home(
            Path(".claude.json"), data=(json.dumps(data, indent=2) + "\n").encode(), mode=0o600
        )

    def system(self):
        if "desktop" not in self.selected:
            return
        print("System files are backed up under /var/lib/dots-backups/" + self.timestamp)
        print(
            "Boot files, fstab, account databases, hostname, snapper and mirrorlist are NOT applied."
        )
        for entry in self.manifest["entries"]:
            rel = safe_relative(entry["path"])
            if rel.parts[0] != "system" or entry["kind"] != "file":
                continue
            target = Path("/") / Path(*rel.parts[1:])
            parents_are_real(target, Path("/"))
            print(f"SYSTEM {target}")
            if not self.args.apply:
                continue
            backup = Path("/var/lib/dots-backups") / self.timestamp / target.relative_to("/")
            self.run_command(["sudo", "install", "-d", "-m", "700", backup.parent])
            self.run_command(
                [
                    "sudo",
                    "bash",
                    "-c",
                    'if [[ -e "$1" || -L "$1" ]]; then cp -a -- "$1" "$2"; fi',
                    "dots",
                    target,
                    backup,
                ]
            )
            raw = render(
                (ROOT / rel).read_bytes(),
                self.home,
                self.args.user,
            )
            if str(target) == "/etc/greetd/config.toml" and self.args.hardware == "auto":
                raw = raw.replace(b"GDK_SCALE=2", b"GDK_SCALE=1")
            with tempfile.NamedTemporaryFile(prefix="dots-system-") as temp:
                temp.write(raw)
                temp.flush()
                self.run_command(
                    ["sudo", "install", "-D", "-m", f"{entry['mode']:o}", temp.name, target]
                )
        self.run_command(["sudo", "locale-gen"])
        if self.args.timezone:
            self.run_command(["sudo", "timedatectl", "set-timezone", self.args.timezone])

    def services(self):
        if "backup" in self.selected:
            self.run_command(["systemctl", "--user", "daemon-reload"])
            self.run_command(["systemctl", "--user", "enable", "home-backup.timer"])
        if "desktop" in self.selected:
            print("Enable desktop services for the next login; nothing is started now.")
            self.run_command(["sudo", "systemctl", "daemon-reload"])
            self.run_command(["sudo", "systemctl", "enable", *SAFE_SERVICES])
            self.run_command(["sudo", "systemctl", "set-default", "graphical.target"])
            self.run_command(["systemctl", "--user", "daemon-reload"])
            self.run_command(["systemctl", "--user", "enable", *USER_SERVICES])
        if "dev" in self.selected:
            self.run_command(["systemctl", "--user", "enable", "podman.socket"])

    def desktop_settings(self):
        if "desktop" not in self.selected:
            return
        settings = json.loads((ROOT / "settings/gsettings.json").read_text())
        for schema, keys in settings.items():
            for key, value in keys.items():
                self.run_command(["gsettings", "set", schema, key, value], timeout=30)
        source = ROOT / "settings/helium-appearance.json"
        prefs = self.home / ".config/net.imput.helium/Default/Preferences"
        if source.exists():
            if (
                self.args.apply
                and subprocess.run(
                    ["pgrep", "-x", "helium"], check=False, stdout=subprocess.DEVNULL
                ).returncode
                == 0
            ):
                raise RuntimeError("Close Helium before applying browser appearance.")
            obj = json.loads(prefs.read_text()) if prefs.exists() else {}
            appearance = json.loads(source.read_text()).get("webkit", {})
            obj.setdefault("webkit", {}).setdefault("webprefs", {}).update(
                appearance.get("webprefs", {})
            )
            self.install_home(
                prefs.relative_to(self.home), data=(json.dumps(obj) + "\n").encode(), mode=0o600
            )

    def tools(self):
        configs = ("config.toml", "conf.d/oxc.toml", "conf.d/sql.toml")
        tools = {}
        for filename in configs:
            relative = ".config/mise/" + filename
            if self.wants_file(relative):
                config = ROOT / "home" / relative
                tools.update(tomllib.loads(config.read_text())["tools"])
        if tools:
            pins = [f"{name}@{version}" for name, version in tools.items()]
            self.run_command(["mise", "-C", "/", "install", *pins])
            self.run_command(["mise", "-C", "/", "reshim"])
        if "nvim" in self.selected:
            self.run_command(
                ["nvim", "--headless", "-S", ROOT / "templates/restore-nvim.lua"], timeout=1800
            )

    def receipt(self):
        if not self.args.apply or not self.written:
            return
        parents_are_real(self.backup / "receipt.json", self.home)
        self.backup.mkdir(mode=0o700, parents=True, exist_ok=True)
        (self.backup / "receipt.json").write_text(json.dumps(self.written, indent=2) + "\n")
        print(f"Backups and file receipt: {self.backup}")


def verify(manifest):
    failures = []
    for entry in manifest["entries"]:
        path = ROOT / safe_relative(entry["path"])
        if entry["kind"] == "symlink":
            valid = path.is_symlink() and os.readlink(path) == entry["target"]
        else:
            valid = path.is_file() and not path.is_symlink() and digest(path) == entry["sha256"]
        if not valid:
            failures.append(str(path.relative_to(ROOT)))
    if failures:
        raise RuntimeError("File verification failed: " + ", ".join(failures))
    print(f"Dotfiles integrity OK: {len(manifest['entries'])} files/links.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--apply",
        action="store_true",
        help="Write files and run the selected commands. Without this flag, preview changes.",
    )
    parser.add_argument(
        "--verify",
        action="store_true",
        help="Verify managed file hashes and symlink targets, then exit",
    )
    parser.add_argument(
        "--home",
        type=Path,
        default=Path.home(),
        help="Restore files to another home directory. Only available when copying files.",
    )
    parser.add_argument("--user", default=os.environ.get("USER", Path.home().name))
    catalog = json.loads((ROOT / "settings/components.json").read_text())
    parser.add_argument(
        "--only",
        choices=sorted(catalog),
        action="append",
        help="Select a component and its dependencies. Repeat to combine components.",
    )
    parser.add_argument("--list", action="store_true", help="List available components and exit")
    parser.add_argument(
        "--timezone", help="Set the timezone with --system. By default, keep the current timezone."
    )
    parser.add_argument(
        "--hardware",
        choices=["auto", "source"],
        default="auto",
        help="Use automatic monitor settings (auto) or my saved laptop layout (source)",
    )
    parser.add_argument(
        "--profile",
        choices=["auto", "laptop", "desktop"],
        default="auto",
        help="Choose whether to show the battery and suspend after 15 minutes of inactivity",
    )
    for flag, description in [
        ("packages", "Install Arch packages and relevant OpenMono fonts"),
        ("aur", "Install AUR packages through Yay"),
        ("system", "Install files under /etc with sudo"),
        ("services", "Enable system and user services without starting them"),
        ("desktop-settings", "Apply GTK, Nautilus and Helium preferences"),
        ("tools", "Install development CLIs through Mise and restore Neovim plugins"),
        ("shell", "Change login shell to Fish"),
        (
            "all",
            "Select packages, AUR, system, services, desktop settings, tools and shell",
        ),
    ]:
        parser.add_argument("--" + flag, action="store_true", help=description)
    args = parser.parse_args()
    if args.list:
        for name, spec in catalog.items():
            print(f"{name:12s} {spec['description']}")
        return
    if sys.version_info < (3, 12):  # noqa: UP036 -- give older bootstrap interpreters a clear error
        parser.error("Python 3.12+ is required (current Arch's python package is suitable).")
    manifest = json.loads((ROOT / "manifest.json").read_text())
    if args.verify:
        verify(manifest)
        return
    if args.all:
        for flag in [
            "packages",
            "aur",
            "system",
            "services",
            "desktop_settings",
            "tools",
            "shell",
        ]:
            setattr(args, flag, True)
    external = any(
        getattr(args, f)
        for f in ["packages", "aur", "system", "services", "desktop_settings", "tools", "shell"]
    )
    if external and args.home.absolute() != Path.home():
        parser.error("Alternate --home is supported only for file restores, not host-wide phases.")
    if args.apply and os.geteuid() == 0:
        parser.error("Run as the target user, not root; sudo is requested only for system changes.")
    if args.apply and external:
        if "ID=arch\n" not in Path("/etc/os-release").read_text():
            parser.error("Host-wide restore is supported only on Arch Linux.")
    if (args.packages or args.aur) and platform.machine() != manifest["architecture"]:
        parser.error(
            "These package lists target x86_64 Arch; another architecture needs a separate package port."
        )
    verify(manifest)
    print(
        f"{'APPLY' if args.apply else 'PREVIEW (no changes)'} -> {args.home}; hardware={args.hardware}"
    )
    restore = Restore(args, manifest)
    if "desktop" in restore.selected:
        print(f"Desktop profile: {restore.profile}")
    print("Components: " + ", ".join(sorted(restore.selected)))
    try:
        if args.packages:
            restore.packages()
        if args.aur:
            restore.aur()
        restore.files()
        if args.system:
            restore.system()
        if args.desktop_settings:
            restore.desktop_settings()
        if args.tools:
            restore.tools()
        if args.services:
            restore.services()
        if args.shell and "shell" in restore.selected:
            restore.run_command(["chsh", "-s", "/usr/bin/fish"])
    finally:
        restore.receipt()
    if args.apply and external:
        print("Setup complete. Sign in to apps and MCP servers separately.")
    elif args.apply:
        print("File restore complete.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as error:
        print(f"dots: {error}", file=sys.stderr)
        sys.exit(1)
