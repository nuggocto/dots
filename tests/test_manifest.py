import importlib.util
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

SCRIPT = Path(__file__).resolve().parents[1] / "scripts/update-manifest.py"
SPEC = importlib.util.spec_from_file_location("manifest_update", SCRIPT)
manifest_update = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(manifest_update)


class ManifestTest(unittest.TestCase):
    def test_clone_permissions_do_not_expose_private_settings(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            settings = root / "home/.config/gh/config.yml"
            settings.parent.mkdir(parents=True)
            settings.write_text("version: 1")
            settings.chmod(0o644)
            with patch.object(manifest_update, "ROOT", root):
                manifest = manifest_update.build_manifest()
            self.assertEqual(manifest["entries"][0]["mode"], 0o600)

    def test_generated_bytecode_is_not_managed(self):
        with tempfile.TemporaryDirectory(prefix="dots-manifest-") as temp:
            root = Path(temp)
            config = root / "home/.config/example"
            (config / "__pycache__").mkdir(parents=True)
            (config / "__pycache__/app.cpython-314.pyc").write_bytes(b"bytecode")
            (config / "app.pyc").write_bytes(b"bytecode")
            (config / "app.py").write_text("print('hello')\n")
            with patch.object(manifest_update, "ROOT", root):
                manifest = manifest_update.build_manifest()
            self.assertEqual(
                [entry["path"] for entry in manifest["entries"]],
                ["home/.config/example/app.py"],
            )


if __name__ == "__main__":
    unittest.main()
