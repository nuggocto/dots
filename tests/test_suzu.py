import runpy
import unittest
from pathlib import Path
from types import SimpleNamespace
from xml.etree import ElementTree

SCRIPT = Path(__file__).resolve().parents[1] / "home/.config/hypr/scripts/suzumushi-widget"
widget = runpy.run_path(str(SCRIPT))


class SuzuTest(unittest.TestCase):
    def describe(self, status="Playing", length=180, title="Song", position=90):
        player = SimpleNamespace(status=status, title=title, artist="A & B", length=length)
        result = widget["describe"](player, position)
        for key in ("text", "tooltip"):
            ElementTree.fromstring(f"<root>{result[key]}</root>")
        return result

    def test_title_is_short_and_tooltip_keeps_metadata(self):
        title = "<Live> " + "音" * 20
        result = self.describe(title=title)
        self.assertTrue(result["text"].endswith("…"))
        self.assertIn("&lt;Live&gt; " + "音" * 20, result["tooltip"])
        self.assertIn("A &amp; B", result["tooltip"])
        self.assertIn("01:30 / 03:00", result["tooltip"])

    def test_progress_and_unknown_duration(self):
        start = self.describe(position=0)["text"]
        middle = self.describe()["text"]
        end = self.describe(position=180)["text"]
        self.assertGreater(start.count("35%"), middle.count("35%"))
        self.assertGreater(middle.count("35%"), end.count("35%"))
        self.assertEqual(self.describe(length=None)["text"], end)

    def test_pause_falls_back_to_artist(self):
        result = self.describe(status="Paused", title="")
        self.assertEqual(result["text"], "Ⅱ A &amp; B")
        self.assertEqual(result["class"], "paused")
