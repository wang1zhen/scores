from pathlib import Path
import shutil
import tempfile
import unittest
from unittest.mock import patch

from scripts import cycle, musicxml as mx

ROOT = Path(__file__).resolve().parents[1]


class ChordTests(unittest.TestCase):
    def test_slash_bass_and_fractional_offsets(self):
        harmonies = cycle.xml_harmonies('e1*3/8:m d1*3/8/fis |', 3, 16)
        self.assertEqual(harmonies[1].findtext('offset'), '24')
        self.assertEqual(harmonies[1].findtext('bass/bass-step'), 'F')
        self.assertEqual(harmonies[1].findtext('bass/bass-alter'), '1')
        with self.assertRaises(mx.MusicError):
            cycle.xml_harmonies('g2 |', 3, 16)


@unittest.skipUnless(shutil.which('mscore') and shutil.which('lilypond'), 'Native music tools required')
class WholeCycleTests(unittest.TestCase):
    def setUp(self):
        base = ROOT / 'build/tests'
        base.mkdir(parents=True, exist_ok=True)
        self.directory = Path(self.enterContext(tempfile.TemporaryDirectory(prefix='cycle-', dir=base)))
        self.enterContext(patch.object(cycle.wf, 'BUILD', self.directory / 'build'))
        self.project = self.directory / 'project'
        shutil.copytree(ROOT / 'haruhikage', self.project, ignore=shutil.ignore_patterns('workflow.json'))
        self.source = self.project / 'inbox/current.musicxml'
        self.original = mx.load(self.source)

    def test_unchanged_full_score_preserves_directions_and_harmonies(self):
        cycle.begin(self.project, self.source)
        review = cycle.finish(self.project)
        root = mx.load(review)
        self.assertEqual(len(root.findall('part')), 4)
        for a, b in zip(self.original.findall('part'), root.findall('part')):
            self.assertEqual(mx.compare(mx.measures(a), mx.measures(b)), [])
        self.assertTrue((review.parent/'review-check/musescore-check.mscz').is_file())
        # Next AI turn uses the previous full review, not the stale two-part inbox.
        chosen = cycle.choose_source(self.project, None, cycle.state(self.project))
        self.assertEqual(chosen, review)
        # User's new MuseScore export takes precedence.
        edited = self.source.read_text().replace('<step>B</step>', '<step>C</step>', 1)
        self.source.write_text(edited)
        self.assertEqual(cycle.choose_source(self.project, None, cycle.state(self.project)), self.source)

    def test_ai_note_chord_and_viola_edits_reach_full_review(self):
        cycle.begin(self.project, self.source)
        path = self.project/'ly/violin2.ily'
        text = path.read_text()
        text = text.replace("% @measure 9\n  r8 d'8", "% @measure 9\n  r8 a'8", 1)
        self.assertNotEqual(text, path.read_text())
        path.write_text(text)
        path = self.project/'ly/chords.ily'
        path.write_text(path.read_text().replace('% @measure 9\n  g1*3/4', '% @measure 9\n  a1*3/4:m', 1))
        path = self.project/'ly/viola.ily'
        path.write_text(path.read_text().replace('% @measure 9\n   R1*3/4 |', "% @measure 9\n  c'4 d'4 e'4 |", 1))
        review = cycle.finish(self.project)
        root = mx.load(review)
        rows = [mx.measures(p) for p in root.findall('part')]
        self.assertEqual(rows[1][8]['notes'][1]['pitch'][0], 'A')
        self.assertEqual(rows[2][8]['notes'][0]['pitch'][0], 'C')
        self.assertEqual(rows[0][8]['harmony'][0][1][0][3][0][1], 'A')
        # Original offset dynamics in the source's two \after measures survive.
        original_rows = mx.measures(self.original.findall('part')[1])
        self.assertEqual(rows[1][39], original_rows[39])
        self.assertEqual(rows[1][83], original_rows[83])
        self.assertEqual(len(rows[0]), 139)
        # Four-part MusicXML can be imported as the next editing session.
        cycle.begin(self.project)
        self.assertEqual(cycle.state(self.project)['input_source'], str(review))

    def test_input_changed_mid_session_is_rejected(self):
        cycle.begin(self.project, self.source)
        self.source.write_text(self.source.read_text() + '\n')
        with self.assertRaisesRegex(mx.MusicError, 'changed during AI'):
            cycle.finish(self.project)
        self.assertEqual(cycle.state(self.project)['status'], 'editing')
