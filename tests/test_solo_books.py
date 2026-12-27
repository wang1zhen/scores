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
                            path = base / (book.score(f.stem)[1] + suffix + ".mscz")
                            with ZipFile(path) as z:
                                root = ET.fromstring(z.read(next(n for n in z.namelist() if n.endswith(".mscx"))))
                                self.assertEqual(len(root.findall("Score/Staff/Measure")), len(voices[0].bars), name)
                                style = ET.fromstring(z.read("score_style.mss"))
                                size = SIZES["pattern" if suffix else "standard"]
                                self.assertAlmostEqual(float(style.findtext("Style/spatium")) * 4,
                                                       size * 25.4 / 72.27, places=2)

    def test_scores_match_sources(self):
        for folder in ("bach-cello-suites", "kreutzer-etudes", "paganini-caprices"):
            book = Book(ROOT / "books" / folder)
            expected = {book.target(name): book.state(name) for i in book.editors
                        for f in sorted((book.path / "ly" / i).glob("*.ily")) for name in blocks(f)}
            recorded = book.recorded()
            stale = [name for name in {**expected, **recorded} if expected.get(name) != recorded.get(name)]
            self.assertEqual(stale, [], f"Edit the .ily files in {folder}, then run its -musescore target")
            saved = {str(p.relative_to(book.path / "musescore")) for p in (book.path / "musescore").rglob("*.mscz")}
            self.assertEqual(saved, set(expected))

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
