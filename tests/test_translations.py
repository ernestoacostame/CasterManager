"""Run from the checkout with python3 -m unittest discover -s tests."""
import re
import tempfile
import unittest
from pathlib import Path
from string import Formatter
from unittest.mock import patch

from PyQt6.QtCore import QCoreApplication, QSettings

from src.backend import state_manager


def placeholders(text):
    fields = {name for _, name, _, _ in Formatter().parse(text) if name is not None}
    return fields | set(re.findall(r"%[1-9]\d*", text))


class TranslationTests(unittest.TestCase):
    def test_catalogs_match(self):
        catalogs = state_manager.TRANSLATIONS
        reference = catalogs["en"]
        for lang, catalog in catalogs.items():
            self.assertEqual(reference.keys(), catalog.keys(), lang)
            for key, text in catalog.items():
                with self.subTest(lang=lang, key=key):
                    self.assertTrue(text.strip())
                    self.assertEqual(placeholders(reference[key]), placeholders(text))

    def test_qml_keys_exist(self):
        qml = Path(state_manager.__file__).resolve().parents[1] / "qml"
        for path in qml.glob("*.qml"):
            content = path.read_text(encoding="utf-8")
            keys = set(re.findall(r"stateManager\.strings\.(\w+)", content))
            keys.update(re.findall(r'root\.s\("([^"]+)"', content))
            self.assertFalse(keys - state_manager.TRANSLATIONS["en"].keys(), path.name)

    def test_switch_and_restore_without_hardware(self):
        self.app = QCoreApplication.instance() or QCoreApplication([])
        with tempfile.TemporaryDirectory() as directory:
            path = str(Path(directory) / "settings.ini")

            def settings(*args):
                return QSettings(path, QSettings.Format.IniFormat)

            with patch.object(state_manager, "QSettings", settings), \
                    patch.object(state_manager.DeviceMonitor, "start"):
                manager = state_manager.StateManager()
                manager._live_poll_timer.stop()
                self.addCleanup(manager.executor.shutdown)
                manager._show_name = "Meine Show 🎙"
                manager._faders[0]["name"] = "Channel 1"
                manager._transfer_status = ("msg_mounted_at", {"path": "/media/demo"})
                for code, channel in [("en", "Channel 1"), ("de", "Kanal 1"),
                                      ("es", "Canal 1"), ("de", "Kanal 1")]:
                    manager.setLanguage(code)
                    self.assertEqual(manager.language, code)
                    self.assertEqual(manager.faders[0]["name"], channel)
                    self.assertEqual(manager._faders[0]["name"], "Channel 1")
                    self.assertEqual(manager.showName, "Meine Show 🎙")
                    self.assertIn("/media/demo", manager.transferStatusText)
                manager.setLanguage("invalid")
                manager.settings.sync()
                restored = state_manager.StateManager()
                restored._live_poll_timer.stop()
                self.addCleanup(restored.executor.shutdown)
                self.assertEqual(restored.language, "de")
                self.assertEqual(restored.strings["settings"], "Einstellungen")
