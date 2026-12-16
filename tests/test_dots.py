import os
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


class DotsTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.home = Path(temp.name)
        self.args = ["--home", temp.name, "--only", "desktop", "--profile", "desktop"]
        subprocess.run(
            [ROOT / "restore.sh", *self.args, "--apply"], check=True, capture_output=True
        )

    def diff(self):
        return subprocess.run([ROOT / "dots", "diff", *self.args], capture_output=True, text=True)

    def test_rendered_desktop_matches(self):
        result = self.diff()
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_reports_paths_without_contents_or_writes(self):
        prefs = self.home / ".config/waybar/style.css"
        prefs.write_text("private test data")
        mode = self.home / ".local/bin/theme"
        mode.chmod(0o644)
        link = self.home / ".local/bin/update"
        link.unlink()
        link.symlink_to("missing")
        (self.home / ".config/waybar/config.jsonc").unlink()
        result = self.diff()
        self.assertEqual(result.returncode, 1)
        for label in ("modified", "mode", "link", "missing"):
            self.assertIn(label, result.stdout)
        self.assertNotIn("private test data", result.stdout + result.stderr)
        self.assertEqual(prefs.read_text(), "private test data")
        self.assertEqual(os.readlink(link), "missing")
