import importlib.util
import sys
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "scripts/check-public.py"
sys.path.insert(0, str(SCRIPT.parent))
SPEC = importlib.util.spec_from_file_location("public_check", SCRIPT)
public_check = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(public_check)


class PublicCheckTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix="dots-public-")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)

    def write(self, name, data):
        path = self.root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
        return path

    def test_normal_config_and_env_example_are_allowed(self):
        self.write("home/.config/app/config", b"theme=dark\n")
        self.write(".env.example", b"API_KEY=\n")
        self.assertEqual(public_check.inspect(self.root), [])

    def test_private_files_and_binaries_are_rejected(self):
        self.write("home/.config/git/local.conf", b"[user]\n")
        self.write(".env", b"LOCAL_SETTING=yes\n")
        self.write("tool", b"\x7fELFbinary")
        self.write("database", b"SQLite format 3\0")
        paths = {name for name, _ in public_check.inspect(self.root)}
        self.assertEqual(paths, {"home/.config/git/local.conf", ".env", "tool", "database"})

    def test_credentials_are_reported_without_printing_the_value(self):
        token = ("gh" + "p_" + "a" * 40).encode()
        self.write("config", token)
        findings = public_check.inspect(self.root)
        self.assertEqual(findings, [("config", "possible credential; value not printed")])
        self.assertNotIn(token.decode(), repr(findings))

    def test_account_files_and_live_app_state_are_rejected(self):
        names = {
            "home/.claude.json",
            "home/.netrc",
            "home/.t3/userdata/client-settings.json",
            "home/.config/net.imput.helium/Default/Preferences",
            "home/.t3/userdata/history.json",
            "home/.t3/userdata/settings.json",
        }
        for name in names:
            self.write(name, b'{"providerModelPreferences": {}}')
        self.assertTrue(names <= {name for name, _ in public_check.inspect(self.root)})

    def test_retired_agent_directories_are_rejected(self):
        for directory in [".codex", ".pi", ".grok", ".kimi"]:
            self.write(f"home/{directory}/config", b"theme=dark\n")
        paths = {name for name, _ in public_check.inspect(self.root)}
        for directory in [".codex", ".pi", ".grok", ".kimi"]:
            self.assertIn(f"home/{directory}/config", paths)

    def test_git_identity_must_stay_in_a_local_override(self):
        self.write("home/.config/git/config", b"[user]\nemail=person@example.com\n")
        self.assertEqual(
            public_check.inspect(self.root),
            [
                (
                    "home/.config/git/config",
                    "Git identity belongs in the private local.conf override",
                )
            ],
        )

    def test_symlink_cannot_expose_a_file_outside_the_project(self):
        (self.root / "outside").symlink_to(self.root.parent / "outside-config")
        self.assertEqual(
            public_check.inspect(self.root),
            [("outside", "symlink points outside the public project")],
        )


if __name__ == "__main__":
    unittest.main()
