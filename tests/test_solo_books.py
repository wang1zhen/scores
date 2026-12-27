"""Check the contents of the combined editions and their standalone scores."""
import re
import unittest
import xml.etree.ElementTree as ET
from zipfile import ZipFile

from scripts.common.solo_export import Book, ROOT, SIZES, blocks


class SoloBooks(unittest.TestCase):
    def test_contents(self):
        suites = [f"{suite}{movement}" for suite in range(1, 7) for movement in range(1, 8)]
        for folder, numbers in (
            ("bach-cello-suites", suites),
            ("kreutzer-etudes", [f"{n:02}" for n in range(1, 43)]),
            ("paganini-caprices", [f"{n:02}" for n in range(1, 25)]),
            ("vamos-double-stops", [f"{p}{s}" for p in range(1, 8) for s in range(1, 4)] + ["81"]),
            ("trott-double-stops", [f"1{n:02}" for n in range(1, 31)] + [f"2{n:02}" for n in range(1, 29)]),
        ):
            book = Book(ROOT / "books" / folder)
            for instrument in book.editors:
                with self.subTest(book=folder, instrument=instrument):
                    volume = (book.path / f"{instrument}.ly").read_text()
                    files = sorted((book.path / "ly" / instrument).glob("*.ily"))
                    self.assertEqual([f.stem for f in files], numbers)
                    self.assertEqual(re.findall(r'\\include "ly/([^"]+)"', volume),
                                     [f"{instrument}/{n}.ily" for n in numbers])
                    self.assertIn(r'\include "../shared/solo.ily"', volume)
                    definitions = [v for f in files for v in re.findall(r'^"([^"]+)" =', f.read_text(), re.M)]
                    self.assertCountEqual(re.findall(r'\\"([^"]+)"', volume), definitions)
                    base = book.path / "musescore" / instrument
                    for f in files:
                        for name, voices in blocks(f).items():
                            suffix = "-bowings" if name.endswith("-bowings") else ""
                            path = base / (book.score(instrument, f.stem)[1] + suffix + ".mscz")
                            with ZipFile(path) as z:
                                root = ET.fromstring(z.read(next(n for n in z.namelist() if n.endswith(".mscx"))))
                                self.assertEqual(len(root.findall("Score/Staff/Measure")), len(voices[0].bars), name)
                                style = ET.fromstring(z.read("score_style.mss"))
                                size = SIZES["pattern" if suffix else "standard"]
                                self.assertAlmostEqual(float(style.findtext("Style/spatium")) * 4,
                                                       size * 25.4 / 72.27, places=2)

    def test_scores_match_sources(self):
        for folder in ("bach-cello-suites", "kreutzer-etudes", "paganini-caprices", "vamos-double-stops", "trott-double-stops"):
            book = Book(ROOT / "books" / folder)
            expected = {book.target(name): book.state(name) for i in book.editors
                        for f in sorted((book.path / "ly" / i).glob("*.ily")) for name in blocks(f)}
            recorded = book.recorded()
            stale = [name for name in {**expected, **recorded} if expected.get(name) != recorded.get(name)]
            self.assertEqual(stale, [], f"Edit the .ily files in {folder}, then run its -musescore target")
            saved = {str(p.relative_to(book.path / "musescore")) for p in (book.path / "musescore").rglob("*.mscz")}
            self.assertEqual(saved, set(expected))

    def test_vamos_patterns(self):
        """First and last positions as printed in the publisher's sample (MIDI: lower pair, upper pair)."""
        for number, position, pitches in (
            ("11", 1, (57, 60, 65, 69)), ("13", 7, (74, 77, 83, 86)), ("21", 1, (57, 59, 67, 69)),
            ("23", 7, (74, 76, 84, 86)), ("31", 1, (59, 60, 64, 69)), ("41", 1, (60, 62, 64, 65)),
            ("43", 7, (77, 79, 81, 83)), ("51", 1, (57, 62, 65, 67)), ("53", 7, (74, 79, 83, 84)),
            ("61", 1, (59, 62, 64, 67)), ("71", 1, (57, 59, 69, 71)),
        ):
            with self.subTest(number=number):
                source = ROOT / "books/vamos-double-stops/ly/viola" / f"{number}.ily"
                upper, _ = blocks(source)[f"viola-{number}"]
                self.assertEqual(len(upper.bars), 7 * 24)
                run = upper.bars[24 * (position - 1) + 21].notes  # the four notes in rising order of fingers
                self.assertEqual(tuple(n.pitch for n in run[:4]), pitches)

    def test_vamos_violin(self):
        """The violin edition is the viola edition four staff steps higher in natural notes, mark for mark."""
        folder = ROOT / "books/vamos-double-stops/ly"
        sources = sorted((folder / "viola").glob("*.ily"))
        self.assertEqual(len(sources), 22)
        for source in sources:
            with self.subTest(number=source.stem):
                viola, violin = (blocks(folder / i / source.name)[f"{i}-{source.stem}"] for i in ("viola", "violin"))
                self.assertEqual(violin[0].bars[0].key, 0)
                for low, high in zip(viola, violin, strict=True):
                    pairs = [(a, b) for one, two in zip(low.bars, high.bars, strict=True)
                             for a, b in zip(one.notes, two.notes, strict=True)]
                    for a, b in pairs:
                        self.assertEqual(a.silent, b.silent)
                        if not a.silent:
                            steps = [["cdefgab".index(h.step) + 7 * h.octave for h in n.heads] for n in (a, b)]
                            self.assertEqual([x + 4 for x in steps[0]], steps[1])
                            self.assertEqual({h.alter for h in b.heads}, {0})
                        self.assertEqual((a.at, a.length, a.ratio, a.marks), (b.at, b.length, b.ratio, b.marks))

        # Pattern I in the first two positions, as printed on page 5 of the violin book.
        upper = blocks(folder / "violin/11.ily")["violin-11"][0]
        for bar, pitches in ((21, (64, 67, 72, 76)), (45, (65, 69, 74, 77))):
            self.assertEqual(tuple(n.pitch for n in upper.bars[bar].notes[:4]), pitches)

    def test_trott_viola(self):
        """The viola edition is the violin edition a perfect fifth lower, mark for mark."""
        folder = ROOT / "books/trott-double-stops/ly"
        for source in sorted((folder / "violin").glob("*.ily")):
            with self.subTest(number=source.stem):
                violin, viola = (blocks(folder / i / source.name)[f"{i}-{source.stem}"] for i in ("violin", "viola"))
                for high, low in zip(violin, viola, strict=True):
                    for one, two in zip(high.bars, low.bars, strict=True):
                        self.assertEqual((one.time, one.line), (two.time, two.line))
                        self.assertEqual(None if one.key is None else one.key - 1, two.key)
                        for a, b in zip(one.notes, two.notes, strict=True):
                            self.assertEqual((a.at, a.length, a.marks), (b.at, b.length, b.marks))
                            for x, y in zip(a.heads, b.heads, strict=True):
                                self.assertEqual((x.fingers, x.diamond), (y.fingers, y.diamond))
                                if not a.silent:
                                    self.assertEqual(x.pitch - y.pitch, 7)
                                    steps = ["cdefgab".index(h.step) + 7 * h.octave for h in (x, y)]
                                    self.assertEqual(steps[0] - steps[1], 4)

    def test_trott_readings(self):
        """Bars the first automatic reading of the scan left out or misread (MIDI; a pickup counts as bar 1)."""
        folder = ROOT / "books/trott-double-stops/ly/violin"
        for number, bar, pitches in (
            ("125", 25, [[64, 55], [72, 64]]), ("128", 6, [[79, 71], [74, 67], [71, 62]]),
            ("201", 20, [[76, 72], [72, 66], [72, 64], [71, 62]]), ("209", 17, [[69], [68], [69]]),
            ("224", 14, [[80, 71], [80, 76], [83, 76], [80, 71], [76, 71]]),
        ):
            with self.subTest(number=number):
                notes = blocks(folder / f"{number}.ily")[f"violin-{number}"][0].bars[bar - 1].notes
                self.assertEqual([sorted(n.pitches, reverse=True) for n in notes], pitches)

    def test_engraving_regressions(self):
        def bars(folder, score):
            with ZipFile(ROOT / "books" / folder / "musescore" / (score + ".mscz")) as z:
                document = ET.fromstring(z.read(next(n for n in z.namelist() if n.endswith(".mscx"))))
            return document.findall("Score/Staff/Measure")

        first = bars("kreutzer-etudes", "violin/01")
        self.assertIsNotNone(first[101].find(".//Spanner[@type='HairPin']/next"))
        # The pickup precedes printed measure 1.
        turn = bars("kreutzer-etudes", "violin/20")[36]
        graces = [c for c in turn.iter("Chord") if c.find("grace16after") is not None]
        self.assertEqual(len(graces), 2)
        self.assertIsNotNone(graces[1].find("Spanner[@type='Slur']/next"))
        self.assertIsNotNone(graces[0].find("Spanner[@type='Slur']/prev"))
        self.assertEqual(graces[1].findtext("Note/Accidental/subtype"), "accidentalSharp")

        caprice = bars("paganini-caprices", "viola/16")
        for index, position in [(33, 4), (38, 5)]:
            note = list(caprice[index].iter("Note"))[position]
            self.assertEqual(note.findtext("Accidental/subtype"), "accidentalFlat")

        prelude = bars("bach-cello-suites", "viola/suite-6/1-preludio")
        chord = next(c for c in prelude[97].iter("Chord") if len(c.findall("Note")) == 3)
        self.assertEqual([(n.findtext("pitch"), n.findtext("Fingering/text")) for n in chord.findall("Note")],
                         [("52", "2"), ("61", "4"), ("67", "3")])
