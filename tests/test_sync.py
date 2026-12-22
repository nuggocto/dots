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

    def test_t3_sync_filters_account_state_and_preserves_shortcuts(self):
        client = ".t3/userdata/client-settings.json"
        server = ".t3/userdata/settings.json"
        keys = ".t3/userdata/keybindings.json"
        self.write(client, '{"fontSizeCode": 18, "favorites": ["private"]}')
        model = {"instanceId": "codex", "model": "example"}
        self.write(
            server,
            json.dumps(
                {
                    "defaultModelSelection": {**model, "account": "private"},
                    "providerInstances": ["private"],
                }
            ),
        )
        shortcuts = [{"key": "mod+shift+" + "enter", "command": "chat.new"}]
        self.write(keys, json.dumps(shortcuts))

        self.run_sync("--only", "apps", "--apply")
        self.assertEqual(json.loads((self.saved / client).read_text()), {"fontSizeCode": 18})
        self.assertEqual(
            json.loads((self.saved / server).read_text()), {"defaultModelSelection": model}
        )
        self.assertEqual(json.loads((self.saved / keys).read_text()), shortcuts)
        self.assertIn("No eligible changes", self.run_sync())

    def test_t3_rejects_shortcuts_with_extra_data(self):
        keys = ".t3/userdata/keybindings.json"
        original = (self.saved / keys).read_bytes()
        self.write(keys, '[{"key":"a","command":"chat.new","args":"private"}]')
        output = self.run_sync("--apply", success=False)
        self.assertIn("Unexpected T3 shortcut", output)
        self.assertEqual((self.saved / keys).read_bytes(), original)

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

    def test_discovers_agents_and_only_referenced_public_instructions(self):
        name = ".config/opencode/opencode.json"
        folder = ".config/opencode/instructions"
        local = json.loads((self.saved / name).read_text())
        local["agents"]["auditor"] = {
            "mode": "subagent",
            "model": "example/auditor",
            "description": "Review changes.",
            "permissions": [{"action": "*", "resource": "*", "effect": "allow"}],
            "environment": {"API_KEY": "not-for-export"},
        }

        self.write(f"{folder}/audit.md", "Check the diff.\n")
        self.write(f"{folder}/notes.md", "Unreferenced notes")
        self.write(f"{folder}/private.md", "Personal notes")
        (self.home / folder / "link.md").symlink_to("notes.md")
        local["instructions"] = [
            str(self.home / folder / "audit.md"),
            f"~/{folder}/private.md",
            f"~/{folder}/link.md",
            "~/Documents/notes.md",
        ]
        self.write(name, json.dumps(local))

        preview = self.run_sync("--only", "opencode")
        self.assertIn(f"ADD    home/{folder}/audit.md", preview)
        self.assertFalse((self.saved / folder / "audit.md").exists())

        self.run_sync("--only", "opencode", "--apply")
        saved = json.loads((self.saved / name).read_text())
        auditor = saved["agents"]["auditor"]
        self.assertEqual(auditor["model"], "example/auditor")
        self.assertEqual(auditor["permissions"][0]["effect"], "deny")
        self.assertNotIn("environment", auditor)
        self.assertIn(
            {"action": "subagent", "resource": "auditor", "effect": "ask"},
            saved["agents"]["orchestrator"]["permissions"],
        )

        self.assertIn(f"~/{folder}/audit.md", saved["instructions"])
        self.assertNotIn("~/Documents/notes.md", saved["instructions"])
        for excluded in ("notes.md", "private.md", "link.md"):
            self.assertFalse((self.saved / folder / excluded).exists())

        self.assertIn("No eligible changes", self.run_sync())
        subprocess.run(
            ["python3", self.repo / "scripts/update-manifest.py"], check=True, capture_output=True
        )

    def test_discovery_respects_components_and_skips_local_files(self):
        plugin = ".config/nvim/lua/plugins/outline.lua"
        theme = ".config/zed/themes/sunrise.json"
        private = ".config/nvim/lua/config/local.lua"
        self.write(plugin, "return {}\n")
        self.write(private, "return {}\n")
        self.write(theme, '{"name":"Sunrise"}')

        self.run_sync("--only", "nvim", "--apply")
        self.assertTrue((self.saved / plugin).is_file())
        self.assertFalse((self.saved / private).exists())
        self.assertFalse((self.saved / theme).exists())

        self.run_sync("--only", "zed", "--apply")
        self.assertTrue((self.saved / theme).is_file())
        self.assertIn("No eligible changes", self.run_sync())

    def test_new_instruction_with_credentials_blocks_the_import(self):
        name = ".config/opencode/opencode.json"
        instruction = ".config/opencode/instructions/demo.md"
        original = (self.saved / name).read_bytes()
        manifest = self.manifest.read_bytes()

        self.write(instruction, "password: private-value")
        self.write(name, json.dumps({"instructions": ["~/" + instruction]}))

        output = self.run_sync("--apply", success=False)
        self.assertNotIn("private-value", output)
        self.assertFalse((self.saved / instruction).exists())
        self.assertEqual((self.saved / name).read_bytes(), original)
        self.assertEqual(self.manifest.read_bytes(), manifest)

    def test_discovers_skill_docs_without_private_files_or_scripts(self):
        skill = ".agents/skills/example"
        guide = "Check password hashing and the token format.\n"
        self.write(f"{skill}/SKILL.md", guide)
        self.write(f"{skill}/references/guide.md", "Copy token bytes carefully.\n")
        self.write(f"{skill}/LICENSE", "Example licence\n")
        self.write(f"{skill}/references/private.md", "Local notes")
        self.write(f"{skill}/scripts/run.sh", "exit 1")
        self.write(".agents/skills/unfinished/references/draft.md", "Draft")
        (self.home / skill / "references/link.md").symlink_to("guide.md")

        self.assertIn("No eligible changes", self.run_sync("--only", "opencode"))
        self.assertIn(f"ADD    home/{skill}/SKILL.md", self.run_sync("--only", "skills"))
        self.assertFalse((self.saved / skill).exists())

        self.run_sync("--only", "skills", "--apply")
        folder = self.saved / skill
        files = {str(p.relative_to(folder)) for p in folder.rglob("*") if p.is_file()}
        self.assertEqual(files, {"SKILL.md", "references/guide.md", "LICENSE"})
        self.assertFalse((self.saved / ".agents/skills/unfinished").exists())

        self.write(f"{skill}/SKILL.md", "Updated guide\n")
        self.run_sync("--apply")
        self.assertEqual((folder / "SKILL.md").read_text(), "Updated guide\n")
        self.assertIn("No eligible changes", self.run_sync())

    def test_skill_prose_does_not_hide_credentials(self):
        name = ".agents/skills/example/SKILL.md"
        self.write(name, "Check password hashing. token: private-value")
        output = self.run_sync("--only", "skills", "--apply", success=False)
        self.assertNotIn("private-value", output)
        self.assertFalse((self.saved / name).exists())
