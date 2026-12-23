import argparse
import contextlib
import hashlib
import importlib.util
import io
import json
import os
import shutil
import subprocess
import tempfile
import tomllib
import unittest
from pathlib import Path
from unittest.mock import patch

SCRIPT = Path(__file__).resolve().parents[1] / "scripts/restore.py"
PROJECT = SCRIPT.parents[1]
SPEC = importlib.util.spec_from_file_location("dots_restore", SCRIPT)
restore = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(restore)


def options(home, apply=False, only=None):
    return argparse.Namespace(
        home=home, apply=apply, user="newuser", hardware="auto", profile="auto", only=only
    )


class RestoreTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix="dots-test-")
        self.addCleanup(self.temp.cleanup)
        self.base = Path(self.temp.name)
        self.home = self.base / "new-home"
        self.root = self.base / "snapshot"
        self.root.mkdir()
        shutil.copytree(PROJECT / "home/.config/mise", self.root / "home/.config/mise")
        (self.root / "settings").mkdir()
        shutil.copyfile(
            PROJECT / "settings/components.json", self.root / "settings/components.json"
        )
        shutil.copyfile(PROJECT / "settings/cli-tools.json", self.root / "settings/cli-tools.json")
        self.patch = patch.object(restore, "ROOT", self.root)
        self.patch.start()
        self.addCleanup(self.patch.stop)
        self.stdout = io.StringIO()
        self.output = contextlib.redirect_stdout(self.stdout)
        self.output.__enter__()
        self.addCleanup(self.output.__exit__, None, None, None)
        self.manifest = {"version": 1, "architecture": restore.platform.machine(), "entries": []}

    def test_preview_never_creates_files_or_runs_commands(self):
        action = restore.Restore(options(self.home), self.manifest)
        with patch.object(subprocess, "run", side_effect=AssertionError("external command ran")):
            action.install_home(Path(".config/example"), data=b"new")
            action.run_command(["sudo", "systemctl", "enable", "example"])
            action.receipt()
        self.assertFalse(self.home.exists())

    def test_files_relocate_back_up_and_preserve_unrelated_files(self):
        self.home.mkdir()
        target = self.home / "config"
        target.write_text("original")
        unrelated = self.home / "untouched"
        unrelated.write_text("keep")
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        content = restore.render(b"@HOME@/bin /run/media/@USER@/Backups", self.home, "newuser")
        action.install_home(Path("config"), data=content, mode=0o600)
        action.receipt()
        self.assertEqual(target.read_text(), f"{self.home}/bin /run/media/newuser/Backups")
        self.assertEqual((action.backup / "home/config").read_text(), "original")
        self.assertEqual(unrelated.read_text(), "keep")
        self.assertEqual(target.stat().st_mode & 0o777, 0o600)
        action2 = restore.Restore(options(self.home, apply=True), self.manifest)
        action2.install_home(Path("config"), data=content, mode=0o600)
        self.assertEqual(action2.written, [])
        self.assertFalse(action2.backup.exists())

    def test_symlink_parent_and_path_traversal_are_rejected(self):
        self.home.mkdir()
        outside = self.base / "outside"
        outside.mkdir()
        (self.home / ".config").symlink_to(outside)
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        with self.assertRaisesRegex(ValueError, "symlink parent"):
            action.install_home(Path(".config/example"), data=b"bad")
        for path in ["../escape", "/etc/passwd", "a/../../escape"]:
            with self.assertRaises(ValueError):
                action.install_home(Path(path), data=b"bad")
        self.assertEqual(list(outside.iterdir()), [])

    def test_broken_destination_link_is_backed_up_without_touching_target(self):
        self.home.mkdir()
        old = self.home / "theme"
        old.symlink_to("missing")
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        action.install_home(Path("theme"), link="themes/current")
        self.assertEqual(os.readlink(old), "themes/current")
        self.assertEqual(os.readlink(action.backup / "home/theme"), "missing")

    def test_changed_snapshot_fails_integrity_verification(self):
        file = self.root / "example"
        file.write_text("expected")
        manifest = {
            "entries": [{"path": "example", "kind": "file", "sha256": restore.digest(file)}]
        }
        restore.verify(manifest)
        file.write_text("changed")
        with self.assertRaisesRegex(RuntimeError, "verification failed"):
            restore.verify(manifest)

    def test_all_preview_works_without_archives_and_never_runs_host_commands(self):
        (self.root / "packages").mkdir()
        (self.root / "packages/nvim.arch.txt").write_text("neovim\nodinfmt\n")
        (self.root / "packages/opencode.aur.txt").write_text("opencode-beta\n")
        (self.root / "settings/gsettings.json").write_text("{}")
        (self.root / "home/.agents/skills").mkdir(parents=True)
        (self.root / "manifest.json").write_text(json.dumps(self.manifest))
        with (
            patch.object(restore.sys, "argv", ["restore.py", "--all"]),
            patch.object(restore.Path, "home", return_value=self.home),
            patch.object(subprocess, "run", side_effect=AssertionError("host command ran")),
        ):
            restore.main()
        preview = self.stdout.getvalue()
        self.assertIn("odinfmt", preview)
        install = next(
            line for line in preview.splitlines() if line.startswith("+ mise -C / install ")
        )
        tools = {}
        for config in (self.root / "home/.config/mise").rglob("*.toml"):
            tools.update(tomllib.loads(config.read_text())["tools"])

        self.assertIn("npm:cf", tools)
        expected = [f"{name}@{version}" for name, version in tools.items()]
        self.assertCountEqual(install.removeprefix("+ mise -C / install ").split(), expected)
        self.assertNotIn("odinfmt-bin", preview)
        self.assertFalse(self.home.exists())

    def test_public_files_restore_config_and_shared_skills(self):
        for relative, content in [
            ("home/.config/nvim/config", "path=@HOME@/example\n"),
            ("home/.agents/skills/example/SKILL.md", "# Example skill\n"),
        ]:
            path = self.root / relative
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content)
            self.manifest["entries"].append({"path": relative, "kind": "file", "mode": 0o644})
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        action.files()
        self.assertEqual(
            (self.home / ".config/nvim/config").read_text(), f"path={self.home}/example\n"
        )
        self.assertEqual(
            list(self.home.rglob("SKILL.md")), [self.home / ".agents/skills/example/SKILL.md"]
        )

    def test_nvim_only_leaves_other_configuration_and_system_phases_alone(self):
        (self.home / ".config/fish").mkdir(parents=True)
        fish = self.home / ".config/fish/config.fish"
        fish.write_text("my existing shell")
        for relative in [
            "home/.config/nvim/init.lua",
            "home/.config/fish/config.fish",
            "home/.config/git/config",
        ]:
            path = self.root / relative
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text("new config")
            self.manifest["entries"].append({"path": relative, "kind": "file", "mode": 0o644})
        action = restore.Restore(options(self.home, apply=True, only=["nvim"]), self.manifest)
        action.files()
        with patch.object(action, "run_command") as command:
            action.system()
            action.services()
            action.desktop_settings()
            command.assert_not_called()
            action.tools()
            command.assert_any_call(
                ["nvim", "--headless", "-S", self.root / "templates/restore-nvim.lua"], timeout=1800
            )
            command.assert_called_with(
                ["nvim", "--clean", "-l", self.home / ".config/nvim/lua/config/update_parsers.lua"],
                timeout=1300,
            )
        self.assertEqual(fish.read_text(), "my existing shell")
        self.assertTrue((self.home / ".config/nvim/init.lua").is_file())
        for relative in [".config/git", ".config/themes", ".agents", ".config/opencode"]:
            self.assertFalse((self.home / relative).exists(), relative)

    def test_agent_tools_do_not_install_retired_extensions(self):
        action = restore.Restore(options(self.home, apply=True, only=["agents"]), self.manifest)
        with (
            patch.object(action, "run_command") as command,
            patch.object(restore.shutil, "which", return_value="/usr/bin/pi"),
            patch.object(subprocess, "run", side_effect=AssertionError("extension install ran")),
        ):
            action.tools()
        command.assert_not_called()
        self.assertFalse((self.home / ".local/bin").exists())
        self.assertFalse((self.home / ".pi").exists())

    def test_nvim_all_preview_does_not_request_unrelated_setup(self):
        (self.root / "packages").mkdir()
        (self.root / "packages/nvim.arch.txt").write_text("neovim\ngit\n")
        (self.root / "packages/nvim.aur.txt").write_text("zls-bin\n")
        (self.root / "manifest.json").write_text(json.dumps(self.manifest))
        with (
            patch.object(restore.sys, "argv", ["restore.py", "--only", "nvim", "--all"]),
            patch.object(restore.Path, "home", return_value=self.home),
            patch.object(subprocess, "run", side_effect=AssertionError("host command ran")),
        ):
            restore.main()
        output = self.stdout.getvalue()
        self.assertIn("Components: nvim", output)
        self.assertIn("restore-nvim.lua", output)
        self.assertIn("oxlint@", output)
        self.assertIn("oxfmt@", output)
        for unwanted in [
            "systemctl",
            "gsettings",
            "chsh",
            "atlas-community@",
            "lazysql@",
            "multilib",
            "opencode-beta",
            "hyprland",
        ]:
            self.assertNotIn(unwanted, output)
        self.assertFalse(self.home.exists())

    def test_sql_installs_only_lazysql_from_mise(self):
        action = restore.Restore(options(self.home, only=["sql"]), self.manifest)
        action.tools()
        output = self.stdout.getvalue()
        self.assertIn("aqua:jorgerojas26/lazysql@", output)
        self.assertNotIn("oxlint@", output)
        self.assertNotIn("terraform@", output)

    def test_openmono_rejects_bad_download_before_install(self):
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        with (
            patch.object(restore, "urlopen", return_value=io.BytesIO(b"bad")),
            patch.object(action, "run_command") as run,
        ):
            with self.assertRaisesRegex(ValueError, "checksum"):
                action.openmono()
            run.assert_not_called()

    def test_component_dependencies_are_explicit_and_unknown_names_fail(self):
        catalog = json.loads((self.root / "settings/components.json").read_text())
        self.assertEqual(restore.resolve_components(catalog, ["opencode"]), {"opencode", "skills"})
        self.assertEqual(restore.resolve_components(catalog, ["nvim"]), {"nvim"})
        self.assertFalse(restore.matches_prefix(".config/nvim-old/init.lua", ".config/nvim"))
        with self.assertRaisesRegex(ValueError, "Unknown component"):
            restore.resolve_components(catalog, ["missing"])

    def test_optional_groups_are_not_part_of_the_default_restore(self):
        with patch.object(restore, "ROOT", PROJECT):
            action = restore.Restore(options(self.home), self.manifest)
            packages = set(action.package_names("arch"))
            self.assertFalse(packages & {"steam", "snapper", "postgresql", "proton-vpn-cli"})
            self.assertIn("openai-codex", packages)
            action.services()
            self.assertNotIn("docker.service", self.stdout.getvalue())
            action.selected = {"databases", "docker"}
            self.assertTrue(
                {"mariadb", "postgresql", "valkey"} <= set(action.package_names("arch"))
            )
            action.services()
            self.assertIn("enable docker.service", self.stdout.getvalue())

    def test_snapshots_require_btrfs(self):
        action = restore.Restore(options(self.home, apply=True, only=["snapshots"]), self.manifest)
        with (
            patch.object(subprocess, "check_output", return_value="ext4"),
            patch.object(action, "run_command") as run,
        ):
            with self.assertRaisesRegex(RuntimeError, "Btrfs"):
                action.services()
            run.assert_not_called()

    def test_agents_restore_only_shared_skills(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        with patch.object(restore, "ROOT", PROJECT):
            action = restore.Restore(options(self.home, apply=True, only=["agents"]), manifest)
            action.files()
        self.assertTrue((self.home / ".agents/skills/unslop/SKILL.md").is_file())
        blood = self.home / ".agents/skills/blood"
        self.assertIn("name: blood", (blood / "SKILL.md").read_text())
        self.assertTrue((blood / "references/language.md").is_file())
        self.assertTrue((blood / "examples/hello.blood").is_file())
        self.assertFalse((self.home / ".gemini").exists())

    def test_zed_restores_the_blood_grammar_and_language(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        with patch.object(restore, "ROOT", PROJECT):
            action = restore.Restore(options(self.home, apply=True, only=["zed"]), manifest)
            action.files()
        root = self.home / ".local/share/zed/extensions/installed/blood"
        extension = tomllib.loads((root / "extension.toml").read_text())
        self.assertEqual(extension["language_servers"]["blood"]["languages"], ["Blood"])
        self.assertTrue((root / "extension.wasm").read_bytes().startswith(b"\0asm"))
        self.assertTrue((root / "grammars/blood.wasm").read_bytes().startswith(b"\0asm"))
        self.assertTrue((root / "languages/blood/highlights.scm").is_file())
        self.assertFalse((self.home / ".blood").exists())

    def test_blood_smoke_test_rejects_unexpected_output(self):
        with patch.object(subprocess, "run") as run:
            run.return_value.stdout = "wrong output"
            with self.assertRaisesRegex(RuntimeError, "Unexpected output"):
                restore.Restore.check_blood(Path("blood"), self.base)
            run.return_value.stdout = "hello, world\n"
            restore.Restore.check_blood(Path("blood"), self.base)
            self.assertTrue(run.call_args.kwargs["check"])

    def test_blood_dev_preview_and_existing_toolchain(self):
        action = restore.Restore(options(self.home, only=["dev"]), self.manifest)
        with (
            patch.object(
                shutil, "which", side_effect=lambda name: None if name == "blood" else name
            ),
            patch.object(restore, "urlopen", side_effect=AssertionError("unexpected download")),
        ):
            action.install_clis()
            self.assertIn("Verify and install blood", self.stdout.getvalue())
            self.assertFalse(self.home.exists())

            action.args.apply = True
            binary = self.home / ".blood/bin/blood"
            binary.parent.mkdir(parents=True)
            link = self.home / ".local/bin/blood"
            action.install_clis()
            self.assertFalse(os.path.lexists(link))
            binary.write_text("existing compiler")
            binary.chmod(0o755)
            action.install_clis()
            self.assertTrue(link.samefile(binary))
            action.install_clis()
            self.assertEqual(len(action.written), 1)

    def test_blood_checks_both_downloads_before_running_installer(self):
        action = restore.Restore(options(self.home, apply=True, only=["dev"]), self.manifest)
        spec = json.loads((self.root / "settings/cli-tools.json").read_text())["blood"]
        script = b"exit 0"
        spec["installer"]["sha256"] = hashlib.sha256(script).hexdigest()
        with patch.object(action, "run_command") as run:
            for content, url in [
                (b"bad installer", spec["installer"]["url"]),
                (script, spec["url"]),
            ]:
                responses = [io.BytesIO(content), io.BytesIO(b"bad archive")]
                with (
                    patch.object(restore, "urlopen", side_effect=responses),
                    self.assertRaisesRegex(ValueError, "checksum") as error,
                ):
                    action.install_blood(spec, Path(".local/bin/blood"))
                self.assertIn(url, str(error.exception))
            run.assert_not_called()
        self.assertFalse(self.home.exists())

    def test_bad_cli_checksum_blocks_install(self):
        with patch.object(restore, "urlopen", return_value=io.BytesIO(b"unexpected")):
            with self.assertRaisesRegex(ValueError, "checksum"):
                restore.download_cli({"url": "https://example.org/tool", "sha256": "0" * 64})

    def test_helium_first_run_only_allows_seeded_preferences(self):
        import runpy

        guard = runpy.run_path(str(PROJECT / "home/.local/bin/helium-guard"))
        fresh = guard["new_profile"]
        self.assertTrue(fresh(self.home))
        profile = self.home / "Default"
        profile.mkdir(parents=True)
        (profile / "Preferences").write_text("{}")
        self.assertTrue(fresh(self.home))
        (profile / "Login Data").touch()
        self.assertFalse(fresh(self.home))

    def test_private_artwork_is_not_copied_from_symlinks(self):
        image = self.base / "private.png"
        image.write_bytes(b"\\x89PNG\\r\\n\\x1a\\n")
        link = self.base / "background.png"
        link.symlink_to(image)
        with self.assertRaises(ValueError):
            restore.png(link)

    def test_database_servers_require_explicit_selection(self):
        with patch.object(restore, "ROOT", PROJECT):
            action = restore.Restore(options(self.home, only=["sql"]), self.manifest)
            names = set(action.package_names("arch"))
            self.assertTrue({"postgresql-libs", "mariadb-clients", "sqlite"} <= names)
            for component in action.catalog:
                if component == "databases":
                    continue
                action.selected = restore.resolve_components(action.catalog, [component])
                self.assertFalse(set(action.package_names("arch")) & restore.DATABASE_SERVERS)
                self.assertFalse(set(action.package_names("aur")) & restore.DATABASE_SERVERS)

    def test_database_server_cannot_be_added_to_a_client_package_list(self):
        (self.root / "packages").mkdir()
        (self.root / "packages/sql.arch.txt").write_text("postgresql\n")
        action = restore.Restore(options(self.home, only=["sql"]), self.manifest)
        with self.assertRaisesRegex(ValueError, "Database server packages"):
            action.package_names("arch")

    def test_yay_bootstrap_includes_recipe_viewer(self):
        (self.root / "packages").mkdir()
        (self.root / "packages/apps.aur.txt").write_text("typora\n")
        action = restore.Restore(options(self.home, only=["apps"]), self.manifest)
        with patch.object(shutil, "which", return_value=None):
            action.aur()
        self.assertIn("base-devel git less", self.stdout.getvalue())

    def test_peripheral_battery_does_not_select_laptop_profile(self):
        device = self.base / "mouse"
        device.mkdir()
        (device / "type").write_text("Battery\n")
        (device / "scope").write_text("Device\n")
        self.assertFalse(restore.has_battery(self.base))

        battery = self.base / "BAT0"
        battery.mkdir()
        (battery / "type").write_text("Battery\n")
        self.assertTrue(restore.has_battery(self.base))

    def test_only_display_devices_select_vulkan_drivers(self):
        def device(name, vendor, device_class):
            path = self.base / name
            path.mkdir()
            (path / "vendor").write_text(vendor)
            (path / "class").write_text(device_class)

        device("ethernet", "0x8086", "0x020000")
        device("gpu", "0x1002", "0x030000")
        packages = restore.hardware_packages(self.base)
        self.assertIn("vulkan-radeon", packages)
        self.assertNotIn("vulkan-intel", packages)

        device("integrated", "0x8086", "0x038000")
        self.assertTrue({"vulkan-intel", "vulkan-radeon"} <= restore.hardware_packages(self.base))

    def test_profiles_preserve_lock_and_only_suspend_laptops(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        for profile in ("desktop", "laptop"):
            home = self.home / profile
            args = options(home, apply=True, only=["desktop"])
            args.profile = profile
            with self.subTest(profile=profile), patch.object(restore, "ROOT", PROJECT):
                restore.Restore(args, manifest).files()
                bar = json.loads((home / ".config/waybar/config.jsonc").read_text())
                idle = (home / ".config/hypr/hypridle.conf").read_text()
                monitors = (home / ".config/hypr/monitors.lua").read_text()
                self.assertIn("loginctl lock-session", idle)
                self.assertNotIn("eDP-1", monitors)
                self.assertEqual("systemctl suspend" in idle, profile == "laptop")
                self.assertEqual("battery" in bar["modules-right"], profile == "laptop")

    def test_temperature_ignores_non_cpu_sensors(self):
        for index, (name, value) in enumerate(
            [("nvme", 92000), ("k10temp", 78000), ("coretemp", 54000)]
        ):
            sensor = self.base / f"hwmon{index}"
            sensor.mkdir()
            (sensor / "name").write_text(name + "\n")
            (sensor / "temp1_input").write_text(f"{value}\n")
        output = subprocess.check_output(
            [PROJECT / "home/.config/hypr/scripts/temp"],
            env={**os.environ, "HWMON_ROOT": str(self.base)},
            text=True,
        )
        self.assertEqual(json.loads(output)["text"], "78°C")

    def test_backup_cannot_follow_a_symlink_outside_home(self):
        self.home.mkdir()
        target = self.home / "config"
        target.write_text("original")
        (self.home / ".local").symlink_to(self.base)
        action = restore.Restore(options(self.home, apply=True), self.manifest)
        with self.assertRaisesRegex(ValueError, "symlink parent"):
            action.install_home(Path("config"), data=b"new")
        self.assertEqual(target.read_text(), "original")
        self.assertFalse((self.base / "state").exists())

    def test_t3_font_defaults_preserve_existing_client_settings(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        args = options(self.home, apply=True, only=["apps"])
        with patch.object(restore, "ROOT", PROJECT):
            restore.Restore(args, manifest).files()
            client = self.home / ".t3/userdata/client-settings.json"
            self.assertEqual(json.loads(client.read_text())["fontFamilyCode"], "OpenMono Nerd")
            client.write_text('{"fontFamilyCode": "Custom"}')
            restore.Restore(args, manifest).files()
            self.assertEqual(json.loads(client.read_text()), {"fontFamilyCode": "Custom"})

    def test_desktop_installs_bundled_wallpapers(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        with patch.object(restore, "ROOT", PROJECT):
            action = restore.Restore(options(self.home, apply=True, only=["desktop"]), manifest)
            action.files()
        images = list((PROJECT / "extras/artwork/wallpaper").glob("*.png"))
        self.assertTrue(images)
        for image in images:
            self.assertEqual(
                (self.home / "Pictures/wallpaper" / image.name).read_bytes(), image.read_bytes()
            )

    def test_wallpaper_picker_reports_missing_directory_without_traceback(self):
        picker = PROJECT / "home/.config/hypr/scripts/wallpaper-picker"
        result = subprocess.run(
            [restore.sys.executable, str(picker), str(self.base / "missing")],
            capture_output=True,
            text=True,
            timeout=15,
        )
        self.assertEqual(result.returncode, 1)
        self.assertIn("no such directory", result.stderr)
        self.assertNotIn("Traceback", result.stderr)

    def test_all_managed_home_files_have_a_component(self):
        manifest = json.loads((PROJECT / "manifest.json").read_text())
        catalog = json.loads((PROJECT / "settings/components.json").read_text())
        prefixes = [prefix for spec in catalog.values() for prefix in spec["home"]]
        for entry in manifest["entries"]:
            if entry["path"].startswith("home/"):
                relative = entry["path"].removeprefix("home/")
                self.assertTrue(
                    any(restore.matches_prefix(relative, prefix) for prefix in prefixes), relative
                )


if __name__ == "__main__":
    unittest.main()
