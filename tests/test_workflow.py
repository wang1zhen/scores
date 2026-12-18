from __future__ import annotations

import importlib.util
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import xml.etree.ElementTree as ET

from scripts.common import musicxml as mx
from scripts import workflow as wf

ROOT = Path(__file__).resolve().parents[1]


def reference_score_path():
    project = ROOT / 'arrangements/haruhikage'
    return project / wf.read_project(project)['source']


def score(body, attributes='<divisions>4</divisions><key><fifths>1</fifths><mode>major</mode></key><time><beats>6</beats><beat-type>8</beat-type></time><clef><sign>G</sign><line>2</line></clef>'):
    return ET.fromstring('<score-partwise version="3.0"><part-list><score-part id="P1"><part-name>Violin</part-name></score-part></part-list><part id="P1"><measure number="1"><attributes>' + attributes + '</attributes>' + body + '</measure></part></score-partwise>')


def note(step='C', duration=4, extra='', octave=4, kind='quarter'):
    return f'<note><pitch><step>{step}</step><octave>{octave}</octave></pitch><duration>{duration}</duration><voice>1</voice><type>{kind}</type>{extra}</note>'


class MusicXMLTests(unittest.TestCase):
    def test_compound_beams_separate_beats_and_keep_secondary_beams(self):
        durations = [(2, "eighth")] + [(1, "16th")] * 4 + [(2, "eighth")] * 3
        part = score("".join(note(duration=d, kind=kind) for d, kind in durations)).find("part")
        rows = mx.measures(part)
        mx.fill_compound_beams(part, rows)
        mx.fill_compound_beams(part, rows)
        self.assertEqual([b.text for b in part.findall(".//beam[@number='1']")],
                         ["begin", "continue", "continue", "continue", "end", "begin", "continue", "end"])
        self.assertEqual([b.text for b in part.findall(".//beam[@number='2']")],
                         ["begin", "continue", "continue", "end"])

    def test_backup_chord_and_offsets(self):
        body = note('C') + note('E', extra='<chord/>') + '<harmony><root><root-step>G</root-step></root><kind>dominant</kind><bass><bass-step>B</bass-step></bass><offset>-2</offset></harmony>'
        body += note('G', 8) + '<backup><duration>12</duration></backup>' + note('C', 12).replace('<voice>1</voice>', '<voice>2</voice>')
        row = mx.measures(score(body).find('part'))[0]
        self.assertEqual([n['onset'] for n in row['notes']], ['0', '0', '1', '0'])
        self.assertEqual(row['harmony'][0][0], '1/2')
        self.assertEqual(row['extent'], '3')
        self.assertEqual(mx.validate([row]), [])

    def test_lost_harmony_and_overfull_measure_are_detected(self):
        a = score(note(duration=12) + '<harmony><root><root-step>G</root-step></root><kind>major</kind></harmony>')
        b = score(note(duration=16))
        differences = mx.compare(mx.measures(a.find('part')), mx.measures(b.find('part')))
        self.assertTrue(any('harmony' in d for d in differences))
        self.assertTrue(mx.validate(mx.measures(b.find('part'))))

    def test_closed_and_crossing_ties_and_slurs(self):
        a = score(note(duration=6, extra='<tie type="start"/><notations><slur type="start" number="1"/></notations>') + note(duration=6, extra='<tie type="stop"/><notations><slur type="stop" number="1"/></notations>'))
        self.assertEqual(mx.boundary_errors(mx.measures(a.find('part'))), [])
        b = score(note(duration=12, extra='<tie type="stop"/>'))
        self.assertTrue(mx.boundary_errors(mx.measures(b.find('part'))))

    def test_extract_inherits_context_and_drops_harmony_only_on_request(self):
        root = score(note(duration=12))
        ET.SubElement(root.find('part'), 'measure', number='2').extend([ET.fromstring(note(duration=12)), ET.fromstring('<harmony><root><root-step>G</root-step></root><kind>major</kind></harmony>')])
        sliced = mx.extract(root, 'P1', 2, 2, harmonies=False)
        row = mx.measures(sliced.find('part'))[0]
        self.assertEqual(row['expected'], '3')
        self.assertEqual(row['harmony'], [])
        self.assertEqual(row['notes'][0]['duration'], '3')


class LilyPondTests(unittest.TestCase):
    def test_harmony_timing_is_preserved_despite_converter_warnings(self):
        source = mx.load(reference_score_path())
        bars = wf.harmony_bars(source.find('part'))
        self.assertEqual(len(bars), 139)
        self.assertEqual(bars[43], 'e1*3/8:m d1*3/8/fis |')
        self.assertEqual(bars[44], 'g1*3/4 |')
        self.assertEqual(bars[59], 'g1*1/4 c1*1/2:maj7 |')

    def test_chordmode_and_braces_in_comments(self):
        text = 'harmonies = \\chordmode { % } not a delimiter\n g2. | }\nother = { c4 }'
        self.assertIn('g2.', wf.assignment_body(text, 'harmonies'))
        self.assertNotIn('c4', wf.assignment_body(text, 'harmonies'))

    def test_managed_measure_markers(self):
        text = wf.managed_text('partMusic', ['c4 d e |', 'f2. |'])
        self.assertTrue(text.startswith('\\version "2.24.4"\n'))
        self.assertEqual(text.count('% @measure'), 2)
        self.assertEqual(wf.parse_range('9-16'), (9, 16))
        with self.assertRaises(mx.MusicError):
            wf.parse_range('9:16')

    def test_converter_measure_labels_before_or_after_music(self):
        context = r'\clef "treble" \time 6/8 \key g \major'
        for body in (context + ' | % 1\nc4 d4 e4 | % 2\nf2.\n',
                     context + ' c4 d4 e4 | % 1\nf2.\n'):
            bars = wf.converted_measures(body, 2)
            self.assertEqual(len(bars), 2)
            self.assertTrue(bars[0].startswith(context))
            self.assertIn('c4 d4 e4', bars[0])
            self.assertEqual(bars[1], 'f2.')
        with self.assertRaisesRegex(mx.MusicError, 'measure count'):
            wf.converted_measures('c2. | % 1\nd2. | % 2\ne2.', 2)

    def test_converter_expands_rests_and_keeps_bar_number_checks(self):
        self.assertEqual(wf.converted_measures('R2. | % 1\n\\barNumberCheck #2', 1), ['R2. |'])
        bars = wf.converted_measures('\\time 6/8 | % 1\nR2.*2 | % 3\nc2. |\n\\barNumberCheck #4\nd2.', 4)
        self.assertEqual(bars, ['\\time 6/8\nR2. |', 'R2. |', 'c2. |', 'd2.'])
        bars = wf.converted_measures('\\time 6/8 | % 1\nR2.*139 \\bar "|."', 139)
        self.assertEqual(len(bars), 139)
        self.assertEqual(bars[0], '\\time 6/8\nR2. |')
        self.assertEqual(bars[-1], 'R2. \\bar "|."')

    def test_double_bars_with_and_without_measure_labels(self):
        for line in (r'c1 \bar "||"', r'c1 \bar "||" % 1'):
            bars = wf.converted_measures(line + '\nd1 | % 2\ne1', 3)
            self.assertEqual(bars, [r'c1 \bar "||" |', 'd1 |', 'e1'])

    def test_incoming_tie_is_not_silently_lost(self):
        self.assertTrue(wf.incoming_tie('g2. ~ |'))
        self.assertTrue(wf.incoming_tie('<g b>2. ~ |'))
        self.assertFalse(wf.incoming_tie('g4 ~ g2 |'))

    def test_hairpin_boundaries(self):
        self.assertTrue(wf.open_hairpin(r'g4\< a2 |'))
        self.assertFalse(wf.open_hairpin(r'g4\< a2\! |'))
        self.assertFalse(wf.open_hairpin(r'g4\< a2\f |'))


@unittest.skipUnless(shutil.which('lilypond') and shutil.which('musicxml2ly'), 'LilyPond tools required')
class ExchangeTests(unittest.TestCase):
    def setUp(self):
        base = ROOT / 'build' / 'tests'
        base.mkdir(parents=True, exist_ok=True)
        self.directory = Path(self.enterContext(tempfile.TemporaryDirectory(prefix='exchange-', dir=base)))

    def cli(self, *args, expected=0):
        import sys
        result = subprocess.run([sys.executable, '-m', 'scripts.workflow', *map(str, args)], cwd=ROOT, capture_output=True, text=True)
        self.assertEqual(result.returncode, expected, result.stdout + result.stderr)
        return result

    def test_real_source_excerpt_and_return(self):
        output = self.directory / 'phrase'
        self.cli('export-excerpt', '--part', 'violin1', '--bars', '9-16', '--output', output)
        source = mx.load(reference_score_path())
        expected = mx.extract(source, 'P1', 9, 16, harmonies=False)
        actual = mx.load(output / 'baseline.musicxml')
        rows = mx.measures(expected.find('part'))
        # The arrangement spells the first beat of m.12 as one dotted rest.
        notes = rows[3]['notes']
        self.assertEqual([(n['pitch'], n['duration']) for n in notes[:2]],
                         [(('rest',), '1'), (('rest',), '1/2')])
        notes[:2] = [dict(notes[0], duration='3/2')]
        # The transcribed source has no tempo. The quartet excerpt inherits 97.
        tempo = ET.fromstring('<metronome><beat-unit>quarter</beat-unit><per-minute>97</per-minute></metronome>')
        rows[0]['directions'] = [('0', '1', mx.tree_value(tempo)), ('0', 'tempo', '97')]
        self.assertEqual(mx.compare(rows, mx.measures(actual.find('part'))), [])
        self.cli('check-excerpt', '--manifest', output / 'manifest.json', '--edited', output / 'edit.musicxml')
        master = wf.digest(ROOT / 'arrangements/haruhikage/ly/violin1.ily')
        self.cli('prepare-return', '--manifest', output / 'manifest.json', '--edited', output / 'edit.musicxml')
        self.assertTrue((output / 'return/candidate.ily').is_file())
        self.assertEqual(wf.digest(ROOT / 'arrangements/haruhikage/ly/violin1.ily'), master)

    def test_full_source_import_preserves_all_measure_boundaries(self):
        text = wf.convert(reference_score_path(), self.directory / 'full.ly')
        names = re.findall(r'(?m)^(Part\w+VoiceOne)\s*=\s*\{', text)
        self.assertEqual(len(names), 2)
        for name in names:
            self.assertEqual(len(wf.converted_measures(wf.assignment_body(text, name), 139)), 139)

    def test_stale_master_is_rejected(self):
        project = self.directory / 'project'
        original = ROOT / 'arrangements/haruhikage'
        shutil.copytree(original / 'ly', project / 'ly')
        shutil.copyfile(original / 'project.json', project / 'project.json')
        output = self.directory / 'phrase'
        self.cli('export-excerpt', '--project', project, '--part', 'violin1', '--bars', '9-16', '--output', output)
        path = project / 'ly/violin1.ily'
        path.write_text(path.read_text() + '\n% later edit\n')
        result = self.cli('check-excerpt', '--manifest', output / 'manifest.json', '--edited', output / 'edit.musicxml', expected=1)
        self.assertIn('Stale exchange', result.stderr)

    def test_intentional_pitch_edit_and_invalid_rhythm(self):
        output = self.directory / 'phrase'
        self.cli('export-excerpt', '--part', 'violin1', '--bars', '9-16', '--output', output)
        edited = output / 'edit.musicxml'
        root = mx.load(edited)
        root.find('part/measure/note/pitch/step').text = 'C'
        ET.ElementTree(root).write(edited, encoding='utf-8', xml_declaration=True)
        self.cli('check-excerpt', '--manifest', output / 'manifest.json', '--edited', edited, expected=1)
        self.cli('check-excerpt', '--manifest', output / 'manifest.json', '--edited', edited, '--allow-changes')
        self.cli('prepare-return', '--manifest', output / 'manifest.json', '--edited', edited)
        root.find('part/measure/note/duration').text = '999999'
        ET.ElementTree(root).write(edited, encoding='utf-8', xml_declaration=True)
        self.cli('check-excerpt', '--manifest', output / 'manifest.json', '--edited', edited, '--allow-changes', expected=1)

    def test_double_stops_are_rejected_before_corrupt_export(self):
        with self.assertRaisesRegex(mx.MusicError, 'double stops'):
            wf.export_xml("\\score { \\new Staff { \\time 6/8 <g' b'>2. | } }", self.directory / 'chord.musicxml')

    def test_tuplets_are_rejected_before_corrupt_export(self):
        with self.assertRaisesRegex(mx.MusicError, 'tuplets'):
            wf.export_xml("\\score { \\new Staff { \\time 6/8 g'4. \\tuplet 3/2 { c''8 d'' e'' } r8 | } }", self.directory / 'tuplet.musicxml')

    def test_dynamics_and_ties_roundtrip(self):
        text = r'''\version "2.24.4"
\score { \new Staff { \clef treble \key g \major \time 6/8
g'4.\p c''8( d'' e'') |
g'4.(\< ~ g'4.\! | g'2.\f) |
} }'''
        original = self.directory / 'original.musicxml'
        root = wf.export_xml(text, original)
        self.assertEqual(mx.boundary_errors(mx.measures(root.find('part'))), [])
        converted = self.directory / 'converted.ly'
        generated = wf.convert(original, converted)
        voice = 'PartPOneVoiceOne'
        body = wf.assignment_body(generated, voice)
        # Generated file uses bar checks; exchange wrapper removes those annotations.
        import re
        body = re.sub(r'\\barNumberCheck\s+#\d+', '', body)
        back = wf.export_xml('\\score { \\new Staff { ' + body + ' } }', self.directory / 'back.musicxml')
        self.assertEqual(mx.compare(mx.measures(root.find('part')), mx.measures(back.find('part'))), [])


class LayoutProbeTests(unittest.TestCase):
    def setUp(self):
        base = ROOT / 'build/tests'
        base.mkdir(parents=True, exist_ok=True)
        directory = tempfile.TemporaryDirectory(prefix='probe-', dir=base)
        self.addCleanup(directory.cleanup)
        self.source = Path(directory.name) / 'probe.tex'
        self.script = ROOT / 'books/galamian-scales-book/scripts/inspect_layout.py'

    def test_accepts_224_and_226_geometry_probes(self):
        for name in ('textwidth', 'paperwidth'):
            with self.subTest(name=name):
                self.source.write_text('\\begin{document}\n\\typeout{' + name + '=\\the\\' + name + '}\n\\end{document}')
                with patch.object(sys, 'argv', [str(self.script), str(self.source)]), patch('subprocess.run') as run:
                    run.return_value.returncode = 0
                    with self.assertRaises(SystemExit) as result:
                        runpy.run_path(str(self.script))
                    self.assertEqual(result.exception.code, 0)
                    run.assert_called_once()
                self.assertIn(r'\null\end{document}', self.source.read_text())

    def test_rejects_unrelated_document_without_modifying_it(self):
        text = r'\begin{document}Original\end{document}'
        self.source.write_text(text)
        with patch.object(sys, 'argv', [str(self.script), str(self.source)]), patch('subprocess.run') as run:
            with self.assertRaisesRegex(SystemExit, 'geometry inspection'):
                runpy.run_path(str(self.script))
            run.assert_not_called()
        self.assertEqual(self.source.read_text(), text)


class ScaleTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        spec = importlib.util.spec_from_file_location('scales', ROOT / 'books/galamian-scales-book/scripts/scales.py')
        cls.scales = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(cls.scales)

    def test_all_existing_scales_match_pattern(self):
        self.assertEqual(self.scales.check_book(), [])

    def test_double_sharps_and_melodic_minor_descent(self):
        notes = self.scales.expected('ais', 3, 'melodic-minor')
        self.assertEqual(len(notes), 48)
        self.assertIn(2, [alter for _, alter in notes[:24]])
        self.assertEqual(self.scales.DEGREES[-1], 1)
        self.assertNotEqual(notes[11], notes[26])


if __name__ == '__main__':
    unittest.main()
