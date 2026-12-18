from pathlib import Path
import json
import shutil
import tempfile
import unittest
from unittest.mock import patch
from zipfile import ZipFile

from scripts import clean, cycle
from scripts.common import musicxml as mx
from scripts.projects import DEFAULT, ROOT, resolve_project


class ProjectTests(unittest.TestCase):
    def setUp(self):
        base = ROOT / "build/tests"
        base.mkdir(parents=True, exist_ok=True)
        self.root = Path(self.enterContext(tempfile.TemporaryDirectory(dir=base)))

    def test_project_lookup(self):
        self.assertEqual(resolve_project("haruhikage"), DEFAULT)
        self.assertEqual(resolve_project("love-2000"), ROOT / "arrangements/love-2000")
        self.assertEqual(resolve_project("viola-scales"), ROOT / "studies/viola-scales")
        self.assertEqual(resolve_project(str(self.root)), self.root)
        with self.assertRaises(ValueError):
            resolve_project("unknown")

    def test_clean_preserves_session_and_unrelated_files(self):
        build = self.root / "build"
        self.enterContext(patch.object(clean, "ROOT", self.root))
        self.enterContext(patch.object(clean, "BUILD", build))
        project = self.root / "arrangements/example"
        project.mkdir(parents=True)
        (project / "project.json").touch()
        protected = ["repository-backups/saved", "example/cycles/input", "example/review/example.musicxml",
                     "example/score/personal.pdf", "example/exchange/edit.musicxml", "example/analysis/source",
                     "other/parts/viola.pdf", "tmp/data"]
        generated = "example/score/quartet.pdf"
        cache = "cache/uv/test"
        for path in [*protected, generated, cache]:
            (build / path).parent.mkdir(parents=True, exist_ok=True)
            (build / path).touch()
        clean.clean(project, False, True)
        self.assertTrue((build / generated).exists())
        clean.clean(project, False, False)
        self.assertFalse((build / generated).exists())
        self.assertTrue((build / cache).exists())
        clean.clean(project, True, False)
        self.assertFalse((build / cache).exists())
        self.assertTrue(all((build / p).exists() for p in protected))
        (build / "example/parts").symlink_to(build / "other/parts")
        with self.assertRaises(ValueError):
            clean.clean(project, False, False)
        self.assertTrue((build / "other/parts/viola.pdf").exists())

    def test_recover_review_without_local_history(self):
        project = self.root / "haruhikage"
        (project / "musescore").mkdir(parents=True)
        saved = project / "musescore/haruhikage.musicxml"
        shutil.copyfile(DEFAULT / "musescore" / saved.name, saved)
        self.assertEqual(cycle.choose_source(project, None, {}), saved)
        self.assertEqual([len(p.findall("measure")) for p in mx.load(saved).findall("part")], [111] * 4)
        previous = {"status": "complete", "review": str(self.root / "missing"), "review_sha256": cycle.wf.digest(saved)}
        self.assertEqual(cycle.choose_source(project, None, previous), saved)
        previous["review_sha256"] = "newer"
        with self.assertRaisesRegex(mx.MusicError, "Missing last review"):
            cycle.choose_source(project, None, previous)
        (project / "inbox").mkdir()
        inbox = project / "inbox/current.musicxml"
        inbox.touch()
        self.assertEqual(cycle.choose_source(project, None, previous), inbox)

    @unittest.skipUnless(shutil.which("mscore") and shutil.which("lilypond"), "Native music tools required")
    def test_love_quartet_roundtrip(self):
        original = resolve_project("love-2000")
        project = self.root / original.name
        for folder in ("ly", "musescore"):
            shutil.copytree(original / folder, project / folder)
        shutil.copyfile(original / "project.json", project / "project.json")
        self.enterContext(patch.object(cycle.wf, "BUILD", self.root / "build"))
        directory = cycle.begin(project)
        review = cycle.finish(project)
        self.assertEqual((project / "ly/score.ly").read_bytes(), (original / "ly/score.ly").read_bytes())
        published = cycle.wf.BUILD / project.name / "review/love-2000.musicxml"
        self.assertEqual(published.read_bytes(), review.read_bytes())
        before, after = mx.load(directory / "input.musicxml"), mx.load(review)
        self.assertEqual(len(after.findall("part")), 4)
        for a, b in zip(before.findall("part"), after.findall("part")):
            self.assertEqual(mx.compare(mx.measures(a), mx.measures(b)), [])
        with ZipFile(directory / "review-check/musescore-check.mscz") as z:
            mix = json.loads(z.read("audiosettings.json"))
        self.assertEqual(mix["activeSoundProfile"], "MuseSounds")
        self.assertEqual(mix["aux"][0]["out"]["fxChain"]["0"]["resourceMeta"]["id"], "Muse Reverb")
        self.assertEqual([t["in"]["resourceMeta"]["id"] for t in mix["tracks"]], ["103","104","105","106","167"])
        chord = mix["tracks"][-1]
        self.assertEqual((chord["partId"], chord["instrumentId"], chord["out"]["volumeDb"]), ("1", "chord_symbols", -6))
