import importlib.util
import io
import json
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest.mock import Mock, patch

SCRIPT = Path(__file__).resolve().parents[1] / "home/.config/hypr/scripts/thorn_status.py"
SPEC = importlib.util.spec_from_file_location("thorn_status", SCRIPT)
thorn = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(thorn)


class ThornTest(unittest.TestCase):
    def setUp(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.cache = Path(folder.name)
        self.output = self.enterContext(redirect_stdout(io.StringIO()))
        self.enterContext(patch.object(thorn.shutil, "which", return_value="/bin/mock"))
        self.notify = self.enterContext(patch.object(thorn.subprocess, "run"))
        self.clock = self.enterContext(patch.object(thorn.time, "time", return_value=1000))
        self.versions = ["1.17.3"]
        self.query = Mock(
            return_value=json.dumps(
                {"terraform": [{"version": "1.17.3"}], "npm:cf": [{"version": "1.1.0"}]}
            )
        )
        self.fetch = Mock(side_effect=self.registry)

    def registry(self, url):
        if url.endswith("/releases/latest"):
            return '{"tag_name":"v0.3.4"}'
        if "/git/trees/" in url:
            return json.dumps(
                {
                    "sha": "a" * 40,
                    "tree": [{"path": ".index/terraform.json"}, {"path": ".index/cf.json"}],
                }
            )
        self.assertIn("/" + "a" * 40 + "/", url)
        if url.endswith("/cf/package.json"):
            return '{"homepage":"https://github.com/cloudfoundry/cli"}'
        if url.endswith("/terraform/package.json"):
            return '{"homepage":"https://developer.hashicorp.com/terraform"}'
        if url.endswith("/.index/terraform.json"):
            return json.dumps({"versions": self.versions})
        self.fail(url)

    def check(self, **flags):
        return thorn.run(
            self.cache,
            self.query,
            self.fetch,
            lambda path, data: path.write_text(json.dumps(data)),
            **flags,
        )

    def test_exact_project_and_version_only(self):
        self.assertEqual(self.check(), 0)
        self.query.assert_called_once_with("mise", "-C", "/", "ls", "--global", "--json")
        self.assertIn("1/2 (50%)", self.output.getvalue())
        self.assertIn("Project unconfirmed  cf", self.output.getvalue())
        self.notify.assert_not_called()

    def test_weekly_refresh_notifies_only_for_new_matches(self):
        self.versions = ["1.15.9"]
        self.check(background=True)
        self.fetch.reset_mock()
        self.versions = ["1.17.3"]
        self.clock.return_value += thorn.WEEK - 1
        self.check(background=True)
        self.fetch.assert_not_called()
        self.clock.return_value += 1
        self.check(background=True)
        self.assertEqual(self.output.getvalue(), "")
        self.check(refresh=True)
        self.notify.assert_called_once_with(
            ["notify-send", "New Thorn matches", "terraform"], timeout=5
        )

    def test_failed_refresh_keeps_last_result(self):
        self.check()
        self.fetch.side_effect = OSError("offline")
        self.assertEqual(self.check(refresh=True), 1)
        self.assertIn("stale", self.output.getvalue())
        self.assertEqual(self.check(), 0)
        self.notify.assert_not_called()

    def test_changed_mise_version_invalidates_manual_cache(self):
        self.check()
        self.query.return_value = '{"terraform":[{"version":"2.0.0"}]}'
        self.check()
        self.assertIn("Version unavailable  terraform", self.output.getvalue())

    def test_no_mise_needs_no_registry_access(self):
        with patch.object(thorn.shutil, "which", return_value=None):
            self.check(background=True)
        self.fetch.assert_not_called()
        self.query.assert_not_called()

    def test_incomplete_index_cannot_erase_matches(self):
        self.check()
        self.fetch.side_effect = ['{"tag_name":"v0.3.5"}', '{"sha":"abc","truncated":true}']
        self.assertEqual(self.check(refresh=True), 1)
        self.assertIn("Incomplete Thorn registry", self.output.getvalue())
        self.assertEqual(self.check(), 0)
