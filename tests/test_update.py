import importlib.util
import io
import json
import os
import pty
import subprocess
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest.mock import call, patch

UPDATE = Path(__file__).resolve().parents[1] / "home/.config/hypr/scripts/update"
SPEC = importlib.util.spec_from_file_location("updater", UPDATE.with_name("updater.py"))
app = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(app)


class UpdateTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.enterContext(redirect_stdout(io.StringIO()))
        self.enterContext(
            patch.multiple(
                app,
                STATE=self.root,
                CACHE=self.root / "cache",
                TRUST=self.root / "trusted.json",
                LOCK=self.root / "lock",
                LOG=self.root / "pacman.log",
                REFRESH=self.root / "refresh",
            )
        )
        app.LOG.touch()
        self.enterContext(patch.object(app, "LOCAL_PACKAGES", self.root / "local-packages"))
        self.run_command = self.enterContext(patch.object(app.subprocess, "call", return_value=0))
        self.enterContext(
            patch.object(
                app.shutil, "which", side_effect=lambda name: name if name == "yay" else None
            )
        )
        self.enterContext(patch.object(app, "query", return_value=""))

    def test_desktop_launcher_with_tty_input_and_hidden_output_opens_ghostty(self):
        ghostty = self.root / "ghostty"
        ghostty.write_text('#!/bin/sh\necho "$*"\n')
        ghostty.chmod(0o755)
        (self.root / "readlink").symlink_to("/usr/bin/readlink")
        master, slave = pty.openpty()
        self.addCleanup(os.close, master)
        self.addCleanup(os.close, slave)
        result = subprocess.run(
            ["/bin/bash", str(UPDATE)],
            stdin=slave,
            capture_output=True,
            text=True,
            env={**os.environ, "PATH": str(self.root)},
            timeout=5,
            check=True,
        )
        self.assertIn("--title=System update", result.stdout)
        self.assertIn(f"-e {UPDATE}", result.stdout)

    def test_current_machine_hides_icon_but_query_failure_is_visible(self):
        data = app.check()
        self.assertEqual(app.widget(data)["text"], "")
        with patch.object(app, "official", side_effect=RuntimeError("offline")):
            data = app.check()
        self.assertEqual(app.widget(data)["class"], "warning")
        self.assertIn("offline", app.widget(data)["tooltip"])
        self.run_command.assert_not_called()

    def test_maintainer_changes_persist_until_approved(self):
        item = dict(Name="tool", Version="1", Maintainer="one", OutOfDate=None)
        with (
            patch.object(app, "packages", return_value={"tool": "1"}),
            patch.object(
                app,
                "fetch",
                side_effect=lambda url: json.dumps(dict(type="multiinfo", results=[item])),
            ),
        ):
            app.aur_info()
            item.update(Maintainer=None, OutOfDate=1)
            for _ in range(2):
                note = app.aur_info()[1]["tool"]
                for warning in ("orphaned", "out of date", "changed from one"):
                    self.assertIn(warning, note)

    def test_locked_database_stops_upgrade(self):
        app.LOCK.touch()
        with (
            patch.object(app, "fetch", return_value=b"<rss/>"),
            patch.object(app, "snapshots", return_value=""),
        ):
            self.assertEqual(app.upgrade("all"), 1)
        self.run_command.assert_not_called()

    def test_failed_official_transaction_stops_aur(self):
        self.run_command.return_value = 7
        with (
            patch.object(app, "health", return_value=True),
            patch("builtins.input", side_effect=["y", "q"]),
            patch.object(app, "build") as build,
        ):
            self.assertEqual(app.upgrade("all"), 7)
            build.assert_not_called()
        self.run_command.assert_called_once_with(["sudo", "pacman", "-Syu"])

    def test_official_transaction_summary(self):
        def transaction(args):
            app.LOG.write_text("[ALPM-SCRIPTLET] ==> root: 42\n[ALPM] upgraded linux (1 -> 2)\n")
            return 0

        self.run_command.side_effect = transaction
        with (
            patch.object(app, "health", return_value=True),
            patch("builtins.input", side_effect=["y", "r", "n", "q"]),
            patch.object(app, "build") as build,
        ):
            self.assertEqual(app.upgrade("official"), 0)
            build.assert_not_called()
        report = json.loads(next(self.root.glob("run-*.json")).read_text())
        self.assertTrue(report["reboot"])
        self.assertEqual(report["official"], ["linux"])
        self.assertEqual(report["snapshots"], ["42"])
        self.assertEqual(report["versions"], ["upgraded linux (1 -> 2)"])
        self.assertEqual(self.run_command.call_count, 1)

    def test_only_approved_aur_targets_reach_yay(self):
        targets = {n: dict(Name=n, Version="2", Maintainer="owner") for n in ("one", "two")}
        report = dict(skipped=[], failed=[])
        self.run_command.return_value = 1
        with (
            patch.object(app, "aur_info", return_value=(targets, {})),
            patch.object(app, "review", side_effect=[False, True]),
        ):
            app.build(report)
        self.assertEqual(report, dict(skipped=["one"], failed=["two"]))
        self.run_command.assert_called_once_with(
            [
                "yay",
                "-S",
                "--aur",
                "--needed",
                "--diffmenu",
                "--answerdiff",
                "All",
                "--confirm",
                "two",
            ]
        )

    def test_declining_both_cleanup_prompts_changes_nothing(self):
        app.query.side_effect = ["unused", "3 candidates"]
        with patch("builtins.input", side_effect=["", "n"]):
            self.assertEqual(app.maintenance(), 0)
        self.run_command.assert_not_called()

    def test_cache_cleanup_is_independent_of_orphan_removal(self):
        app.query.side_effect = ["unused", "3 candidates"]
        with patch("builtins.input", side_effect=["n", "y"]):
            app.maintenance()
        self.assertEqual(self.run_command.call_args_list, [call(["sudo", "paccache", "-r", "-k3"])])

    def test_local_builds_are_never_sent_to_the_aur(self):
        app.LOCAL_PACKAGES.write_text("custom # locally built\n")
        app.save(app.STATE / "maintainers.json", {"old": "owner"})
        with (
            patch.object(app, "packages", return_value={"custom": "1", "old": "1", "unknown": "2"}),
            patch.object(app, "fetch", return_value='{"type":"multiinfo","results":[]}') as fetch,
        ):
            updates, notes = app.aur_info()
        self.assertNotIn("custom", fetch.call_args.args[0])
        self.assertEqual(updates, {})
        self.assertIn("local build", notes["custom"])
        self.assertIn("Unexpected foreign package", notes["custom"])
        self.assertIn("now missing", notes["old"])
        self.assertIn("unknown origin", notes["unknown"])

    def test_repository_candidates_are_advisory_only(self):
        app.query.return_value = "extra tool 1.0-1\ncustom other 3\ncore moved 1 [installed]"
        result = app.repository_options({"tool-bin": "2", "other": "1"}, {"moved": "owner"})
        self.assertIn("extra/tool", result["tool-bin"])
        self.assertIn("core", result["moved"])
        self.assertNotIn("other", result)
        self.run_command.assert_not_called()

    def test_github_release_is_separate_from_aur_upgrade_count(self):
        item = dict(Name="tool-bin", URL="https://github.com/org/tool", Version="1:1.0.0-1")
        app.query.return_value = "1"
        with patch.object(app, "fetch", return_value='{"tag_name":"v1.1.0"}'):
            rows, missing = app.release_checks({"tool-bin": item})
        self.assertFalse(missing)
        self.assertIn("AUR 1.0.0 → upstream 1.1.0", rows[0])
        self.run_command.assert_not_called()

    def test_global_mise_upgrade_requires_approval(self):
        updates = {"tool": {"current": "1", "latest": "2"}}
        report = {"skipped": [], "failed": []}
        with (
            patch.object(app, "mise_updates", return_value=updates),
            patch("builtins.input", return_value=""),
        ):
            app.upgrade_mise(report)
        self.run_command.assert_not_called()
        self.assertEqual(report["skipped"], ["tool"])
        with (
            patch.object(app, "mise_updates", side_effect=[updates, {}]),
            patch("builtins.input", return_value="y"),
        ):
            app.upgrade_mise(report)
        self.run_command.assert_called_once_with(
            ["mise", "-C", "/", "upgrade", "--global", "--bump", "--no-prune", "--", "tool"]
        )
        self.assertEqual(report["mise"], ["tool"])

    def test_full_upgrade_reaches_mise_without_yay(self):
        with (
            patch.object(app, "health", return_value=True),
            patch.object(
                app.shutil, "which", side_effect=lambda name: name if name == "mise" else None
            ),
            patch.object(app, "upgrade_mise") as upgrade,
            patch.object(app, "build") as build,
            patch("builtins.input", side_effect=["y", "q"]),
        ):
            self.assertEqual(app.upgrade("all"), 0)
        build.assert_not_called()
        upgrade.assert_called_once()

    def test_detached_signature_and_unchecked_payload_are_distinct(self):
        info = app.source_info("""validpgpkeys = ABC
source_x86_64 = archive::https://example.org/a
source_x86_64 = archive.asc::https://example.org/a.asc
source_x86_64 = https://example.org/other
sha256sums_x86_64 = abc
sha256sums_x86_64 = SKIP
sha256sums_x86_64 = SKIP""")
        self.assertEqual(info["warnings"], ["Unchecked source · other"])
        self.assertEqual(info["domains"], ["example.org"])
        self.assertEqual(app.verify_signatures(info, self.root), [])
        for name in ("archive", "archive.asc"):
            (self.root / name).touch()
        app.query.return_value = "[GNUPG:] VALIDSIG WRONG 0 WRONG"
        with self.assertRaises(ValueError):
            app.verify_signatures(info, self.root)
        app.query.return_value = "[GNUPG:] VALIDSIG ABC 0 ABC"
        self.assertEqual(app.verify_signatures(info, self.root), ["archive.asc"])

    def test_source_history_keeps_old_policy_until_approved(self):
        app.save(app.TRUST, {"tool": dict(maintainer="old", domains=["example.org"], keys=["ABC"])})
        item = dict(Name="tool", Maintainer="new")
        info = app.source_info("source = https://changed.example/test\nsha256sums = abc")
        change = app.source_changes(item, info)
        self.assertEqual(len(change["notes"]), 4)
        self.assertEqual(change, app.source_changes(item, info))
        app.record_approval("tool", change)
        self.assertFalse(app.source_changes(item, info)["notes"])
        self.assertEqual(change["previous"]["maintainer"], "old")

    def test_revision_change_prevents_approval(self):
        app.query.return_value = "different"
        with self.assertRaisesRegex(ValueError, "different revision"):
            app.confirm_recipe({"PackageBase": "tool"}, {"commit": "original"})

    def test_github_cache_and_rate_limit_backoff(self):
        with patch.object(app, "fetch", return_value='{"tag_name":"v1"}') as fetch:
            self.assertEqual(app.github_tag("org/tool"), "v1")
            self.assertEqual(app.github_tag("org/tool"), "v1")
            fetch.assert_called_once()
        with patch.object(
            app, "fetch", side_effect=app.HTTPError("url", 429, "rate limit", {}, io.BytesIO())
        ) as fetch:
            with self.assertRaises(app.HTTPError):
                app.github_tag("org/second")
            with self.assertRaises(RuntimeError):
                app.github_tag("org/second")
            fetch.assert_called_once()

    def test_trust_matches_restore_package_lists(self):
        packages = UPDATE.parents[4] / "packages"
        expected = {"yay"}
        for path in packages.glob("*.aur.txt"):
            expected.update(path.read_text().splitlines())
        trust = UPDATE.parents[2] / "arch-update/trusted.json"
        self.assertEqual(set(json.loads(trust.read_text())), expected)

    def test_source_cache_refreshes_on_recipe_edit(self):
        item = dict(Name="tool", PackageBase="tool", Version="1", Maintainer="one", LastModified=1)
        with patch.object(app, "fetch", return_value=b"source = example") as fetch:
            app.check_sources(item)
            app.check_sources(item)
            fetch.assert_called_once()
            item["LastModified"] = 2
            app.check_sources(item)
            self.assertEqual(fetch.call_count, 2)
