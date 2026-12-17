"""Exercise the actual command in an isolated checkout and home directory."""

import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class SyncTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory(prefix="dots-sync-test-")
        self.addCleanup(temp.cleanup)

        base = Path(temp.name)
        self.home = base / "live"
        self.repo = base / "dots"
        self.saved = self.repo / "home"
        self.manifest = self.repo / "manifest.json"

        self.home.mkdir()
        shutil.copytree(
            ROOT,
            self.repo,
            symlinks=True,
            ignore=shutil.ignore_patterns(".git", "__pycache__", ".ruff_cache"),
        )

    def run_sync(self, *args, success=True):
        result = subprocess.run(
            [self.repo / "dots", "sync", "--home", self.home, *args],
            text=True,
            capture_output=True,
        )
        output = result.stdout + result.stderr
        self.assertEqual(result.returncode == 0, success, output)
        return output

    def write(self, name, text):
        path = self.home / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)

    def test_preview_apply_and_repeat(self):
        lock = ".config/nvim/lazy-lock.json"
        original = (self.saved / lock).read_bytes()
        manifest = self.manifest.read_bytes()
        self.write(lock, '{"plugin": {"commit": "abc"}}')
        self.write(".config/nvim/local.lua", "private")

        self.assertIn(lock, self.run_sync())
        self.assertEqual(original, (self.saved / lock).read_bytes())
        self.assertEqual(manifest, self.manifest.read_bytes())

        self.run_sync("--apply")
        self.assertEqual((self.home / lock).read_bytes(), (self.saved / lock).read_bytes())
        self.assertFalse((self.saved / ".config/nvim/local.lua").exists())
        self.assertIn("No eligible changes", self.run_sync())
        subprocess.run(
            ["python3", self.repo / "scripts/update-manifest.py"], check=True, capture_output=True
        )

    def test_import_only_selected_fields_and_components(self):
        cli = ".config/opencode/cli.json"
        config = json.loads((self.saved / cli).read_text())
        config["tabs"] = {"layout": "horizontal", "account": "private"}
        config["session"]["permissions"] = "autoaccept"
        self.write(cli, json.dumps(config))
        self.write(".config/opencode/service.json", "private")
        self.write(".config/nvim/init.lua", "unrelated")

        self.run_sync("--only", "opencode", "--apply")
        saved = json.loads((self.saved / cli).read_text())
        self.assertEqual(saved["tabs"]["layout"], "horizontal")
        self.assertNotIn("account", saved["tabs"])
        self.assertEqual(saved["session"]["permissions"], "prompt")
        self.assertFalse((self.saved / ".config/opencode/service.json").exists())
        self.assertNotEqual((self.saved / ".config/nvim/init.lua").read_text(), "unrelated")

    def test_opencode_sync_keeps_public_permissions_and_servers(self):
        name = ".config/opencode/opencode.json"
        public = json.loads((self.saved / name).read_text())
        local = json.loads((self.saved / name).read_text())

        allow_all = [{"action": "*", "resource": "*", "effect": "allow"}]
        local["model"] = "example/test"
        local["permissions"] = allow_all
        for agent in local["agents"].values():
            agent["permissions"] = allow_all

        local["mcp"]["servers"]["browse"]["disabled"] = False
        self.write(name, json.dumps(local))
        self.run_sync("--only", "opencode", "--apply", "--overwrite")

        saved = json.loads((self.saved / name).read_text())
        self.assertEqual(saved["model"], "example/test")
        for key in ("permissions", "agents", "mcp"):
            self.assertEqual(saved[key], public[key])

        self.assertEqual(saved["permissions"][0], {"action": "*", "resource": "*", "effect": "ask"})
        for agent in saved["agents"].values():
            for rule in saved["permissions"] + agent["permissions"]:
                if rule["effect"] == "allow":
                    self.assertIn(rule["action"], {"read", "glob", "grep"})

        for server in saved["mcp"]["servers"].values():
            self.assertTrue(server["disabled"])

    def test_sensitive_change_blocks_the_whole_batch(self):
        original = (self.saved / ".bashrc").read_bytes()
        self.write(".bashrc", "echo hello")
        self.write(".config/nvim/init.lua", 'local token = "private-value"')

        output = self.run_sync("--apply", success=False)
        self.assertNotIn("private-value", output)
        self.assertEqual(original, (self.saved / ".bashrc").read_bytes())

    def test_symlinks_and_runtime_state_are_ignored(self):
        self.write(".config/fish/fish_variables", "private")
        (self.home / ".bashrc").symlink_to(self.home / ".config/fish/fish_variables")
        self.assertIn("No eligible changes", self.run_sync("--apply"))

    def test_desktop_update_keeps_battery_and_home_template(self):
        name = ".config/waybar/config.jsonc"
        text = (self.saved / name).read_text().replace("@HOME@", str(self.home))
        bar = json.loads(text)
        bar["modules-right"].remove("battery")
        self.write(name, json.dumps(bar))
        self.assertIn("No eligible changes", self.run_sync())

        bar["height"] += 1
        self.write(name, json.dumps(bar))
        self.run_sync("--only", "desktop", "--apply")

        saved = json.loads((self.saved / name).read_text())
        self.assertIn("battery", saved["modules-right"])
        self.assertIn("@HOME@", saved["custom/suzumushi"]["exec"])
        self.assertEqual(saved["height"], bar["height"])

    def test_git_edits_need_explicit_overwrite(self):
        def git(*args):
            subprocess.run(["git", *args], cwd=self.repo, check=True, capture_output=True)

        git("init", "-q")
        git("add", "home/.bashrc")
        git("-c", "user.name=Test", "-c", "user.email=test@example.org", "commit", "-qm", "base")

        self.write(".bashrc", "echo first")
        self.run_sync("--apply")
        self.write(".bashrc", "echo second")
        self.assertIn("KEEP", self.run_sync("--apply"))
        self.assertEqual((self.saved / ".bashrc").read_text(), "echo first")

        self.run_sync("--overwrite", "--apply")
        self.assertEqual((self.saved / ".bashrc").read_text(), "echo second")
