"""Export a book of unaccompanied string pieces from LilyPond to MusicXML and MuseScore.

usage: python3 -m scripts.common.solo_export books/BOOK [violin|viola] [NN ...] [--all | --check]

The .ily files are the only source. This reads the plain subset of LilyPond
they use and rejects anything else, then checks every exported score by
reading the notes back out of MuseScore. See the README for the subset.

musescore/sources.json records the source and result of each export. Scores
that still match it are skipped unless --all is given, which is needed after
changing this exporter. --check reads the saved scores back and writes nothing.
"""
from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from hashlib import sha256
from math import lcm
from pathlib import Path
import json
import os
import re
import sys
import xml.etree.ElementTree as ET
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from scripts.common import musescore  # noqa: E402

DIVISIONS = 443520  # per whole note: divisible by 128 and tuplets of 3, 5, 7, 9 and 11
SIZES = {role: int(size) for role, size in re.findall(
    r"#\(define solo-(\w+)-size (\d+)\)", (ROOT / "books/shared/solo.ily").read_text())}
INSTRUMENTS = {"violin": ("Violin", "strings.violin", 41), "viola": ("Viola", "strings.viola", 42)}
FIFTHS = {"c": 0, "g": 1, "d": 2, "a": 3, "e": 4, "b": 5, "fis": 6, "cis": 7,
          "f": -1, "bes": -2, "ees": -3, "aes": -4, "des": -5, "ges": -6, "ces": -7}
CLEFS = {"treble": ("G", 2), "alto": ("C", 3)}
TYPES = {1: "whole", 2: "half", 4: "quarter", 8: "eighth", 16: "16th", 32: "32nd", 64: "64th", 128: "128th"}
STEPS = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}
ALTER = {"": 0, "is": 1, "es": -1, "isis": 2, "eses": -2}
SIGNS = {0: "natural", 1: "sharp", -1: "flat", 2: "double-sharp", -2: "flat-flat"}
SHARPS, FLATS = "FCGDAEB", "BEADGCF"
ARTICULATIONS = {"staccato": "staccato", "accent": "accent", "tenuto": "tenuto",
                 "staccatissimo": "staccatissimo", "marcato": "strong-accent", "espressivo": "soft-accent", "breathe": "breath-mark"}
TECHNICAL = {"upbow": "up-bow", "downbow": "down-bow", "flageolet": "harmonic", "stopped": "stopped"}
# MuseScore turns bow signs below the staff and writes them back under these names.
TURNED = {"ornamentTrill": "trill-mark", "stringsUpBowTurned": "up-bow", "stringsDownBowTurned": "down-bow"}
ORNAMENTS = {"prall": "inverted-mordent", "mordent": "mordent", "turn": "turn", "reverseturn": "inverted-turn"}
TRILLS = {r"\trill": None, r"\startTrillSpan": None, r"\trillParen": None, r"\trillFlat": -1, r"\trillDoubleFlat": -2,
          r"\trillNatural": 0, r"\trillSharp": 1}
DYNAMICS = {"ppp", "pp", "p", "mp", "mf", "f", "ff", "fff", "sf", "sfz", "fz", "fp", "rfz"}
POST = {*ARTICULATIONS, *TECHNICAL, *ORNAMENTS, "segno", *DYNAMICS, *(t[1:] for t in TRILLS), "fermata", "startTextSpan",
        "stopTextSpan", "stopTrillSpan", "laissezVibrer", "glissando", "arpeggio"}
LAYOUT = {f"{a}{b}" for a in ("tuplet", "slur", "stem", "tie", "dots") for b in ("Up", "Down", "Neutral")} | {
    "voiceOne", "voiceTwo", "voiceThree", "voiceFour", "oneVoice", "noBreak", "clearScript", "mergeDifferentlyDottedOn", "flagUp", "chordLeft", "slurToLower", "slurFromLower"}
SPANS = {"onString": ("dashes", "above"), "spanBelow": ("dashes", "below"),
         "hold": ("bracket", "below"), "holdParen": ("bracket", "below"), "holdAbove": ("bracket", "above")}
BARS = {"|.": "light-heavy", "||": "light-light", "|": "regular", ":|.": "backward", ".|:": "forward",
        ":..:": "both", ":|.|:": "both", "": "none"}
STEMS = {"voiceOne": "up", "voiceThree": "up", "stemUp": "up", "voiceTwo": "down", "voiceFour": "down",
         "stemDown": "down", "oneVoice": None, "stemNeutral": None}
VOICES = ("", "-lower", "-middle", "-fourth")
PITCH = r"(?:[a-g](?:isis|eses|is|es)?|r|s)(?![A-Za-z])[',]*[!?]?"
TOKEN = re.compile(r'''\s+|%[^\n]*
  | (?P<string>"[^"]*") | (?P<named>\\"[^"]+") | (?P<slur>\\=[12][()]) | (?P<hairpin>\\[<>!])
  | (?P<command>\\[A-Za-z]+) | (?P<fraction>\d+/\d+)
  | (?P<note>''' + PITCH + r'''(?:\d+\.*)?)
  | (?P<number>\d+\.*) | (?P<word>[a-z]+) | (?P<mark>[_^]) | (?P<punct>[][{}()~|=<>])''', re.X)


class Book:
    """The folder holding ly/, musescore/ and book.json."""

    def __init__(self, path):
        self.path = Path(path).resolve()
        for key, value in json.loads((self.path / "book.json").read_text()).items():
            setattr(self, key, value)

    def score(self, instrument, number):
        """Title and output name of one piece; an entry may be for one instrument only."""
        scores = getattr(self, "scores", {})
        entry = scores.get(f"{instrument}-{number}") or scores.get(number)
        return (entry["title"], entry["file"]) if entry else (self.title.format(int(number)), number)

    def target(self, name):
        """Path below musescore/ of an exported score such as viola-08-bowings."""
        instrument, number, *rest = name.split("-")
        return f"{instrument}/{self.score(instrument, number)[1]}{'-bowings' if rest else ''}.mscz"

    @property
    def manifest(self):
        return self.path / "musescore/sources.json"

    def recorded(self):
        return json.loads(self.manifest.read_text()) if self.manifest.exists() else {}

    def state(self, name):
        """Digests of everything a score is made from, apart from the exporter, and of the score."""
        instrument, number, *rest = name.split("-")
        settings = [self.score(instrument, number)[0], self.composer, self.editors[instrument],
                    SIZES["pattern" if rest else "standard"],
                    getattr(self, "measure_spacing", {}).get(instrument, {}).get(number)]
        source = (self.path / "ly" / instrument / f"{number}.ily").read_bytes()
        score = self.path / "musescore" / self.target(name)
        return {"source": sha256(source + json.dumps(settings).encode()).hexdigest(),
                "score": sha256(score.read_bytes()).hexdigest() if score.exists() else None}


def tokens(text: str) -> list[tuple[str, str]]:
    result, position = [], 0
    while position < len(text):
        match = TOKEN.match(text, position)
        if not match:
            raise ValueError(f"Unsupported LilyPond near {text[position:position + 40]!r}")
        if match.lastgroup:
            result.append((match.lastgroup, match[0]))
        position = match.end()
    return result


def el(parent, tag, text=None, **attributes):
    node = ET.SubElement(parent, tag, {k.replace("_", "-"): str(v) for k, v in attributes.items()})
    if text is not None:
        node.text = str(text)
    return node


class Head:
    """One notehead."""

    def __init__(self, text):
        self.step, alter, octave, self.force = re.fullmatch(r"([a-grs])(isis|eses|is|es)?([',]*)([!?]?)", text).groups()
        self.alter = ALTER[alter or ""]
        self.octave = 3 + octave.count("'") - octave.count(",")
        self.fingers, self.sign, self.tied, self.diamond = [], None, False, False
        self.ties = False  # a tie starts here
        self.parens = False

    @property
    def pitch(self):
        return None if self.step in "rs" else 12 * (self.octave + 1) + STEPS[self.step.upper()] + self.alter


class Note:
    """A note, chord, rest or spacer."""

    def __init__(self, heads, value, previous, ratio, grace):
        self.heads = heads
        self.number, self.dots = (int(value.rstrip(".")), value.count(".")) if value else previous
        self.ratio, self.grace = ratio, grace
        self.length = F(0) if grace else F(1, self.number) * (2 - F(1, 2 ** self.dots)) * (
            F(ratio[1], ratio[0]) if ratio else 1)
        self.marks, self.before = [], []
        self.tie = self.tuplet_start = self.tuplet_stop = self.slide = False
        self.show_number, self.beams, self.beam = True, [], ""
        self.tremolo = None  # (strokes, "start" or "stop") for two notes in alternation
        self.at = F(0)
        self.stem, self.place = None, None  # direction from \\voiceOne etc.; staff place of a rest

    @property
    def pitch(self):
        return self.heads[0].pitch

    @property
    def pitches(self):
        return [h.pitch for h in self.heads]

    @property
    def silent(self):
        return self.heads[0].step in "rs"

    def has(self, *names):
        return any(m[0] in names for m in self.marks)


class Bar:
    def __init__(self, notes, length, nominal):
        self.notes, self.length, self.nominal = notes, length, nominal
        self.line, self.key, self.time, self.pickup = "regular", None, None, False
        self.ending = self.ending_stop = self.start = None

    def __iter__(self):  # keeps "for notes, line in bars" working
        return iter((self.notes, self.line))


class Reader:
    """Read one "name" = \\absolute { ... } block into bars of notes."""

    def __init__(self, text: str):
        self.items, self.i = tokens(text), 0
        self.bars, self.bar, self.pending = [], [], []
        self.value, self.title, self.numeric, self.numbers = (4, 0), None, False, True
        self.nominal, self.partial = F(1), None
        self.new_key = self.new_time = None
        self.continued = self.parens = False
        self.start = None  # "system" or "page" after \break, \pageBreak and the like
        self.stem = None
        self.music(None, None)
        if self.bar:
            raise ValueError("Last bar has no bar check or \\bar")

    def peek(self):
        return self.items[self.i] if self.i < len(self.items) else (None, None)

    def take(self, kind=None, value=None):
        item = self.peek()
        if (kind and item[0] != kind) or (value and item[1] != value):
            raise ValueError(f"Bar {len(self.bars) + 1}: expected {value or kind}, found {item[1]!r}")
        self.i += 1
        return item[1]

    def end_bar(self, line="regular"):
        if self.bar:
            total = sum(n.length for n in self.bar)
            want = self.nominal if self.partial is None else self.partial
            if total != want:
                raise ValueError(f"Bar {len(self.bars) + 1} lasts {total}, not {want}")
            bar = Bar(self.bar, total, self.nominal)
            bar.continued, self.continued = self.continued, False
            bar.start, self.start = self.start, None
            bar.key, bar.time, bar.pickup = self.new_key, self.new_time, self.partial is not None
            self.new_key = self.new_time = self.partial = None
            position = F(0)
            for note in self.bar:
                note.at = position
                position += note.length
            self.bars.append(bar)
            self.bar = []
        if line == "forward" or line == "both":
            self.pending.append(("repeat", None))
        if line == "both":
            line = "backward"
        if line not in ("regular", "forward"):
            self.bars[-1].line = line

    def notes_in(self, ratio, grace, span=None):
        self.take("punct", "{")
        first = len(self.bar)
        self.music(ratio, grace)
        self.take("punct", "}")
        if ratio:
            notes = [n for n in self.bar[first:] if not n.grace]
            total, chunk = F(0), []
            limit = span or sum(n.length for n in notes)
            for note in notes:
                if not chunk:
                    note.tuplet_start, note.show_number = True, self.numbers
                chunk.append(note)
                total += note.length
                if total == limit:
                    note.tuplet_stop, total, chunk = True, F(0), []
            if chunk:
                raise ValueError(f"Bar {len(self.bars) + 1}: tuplet span does not fit its notes")

    def music(self, ratio, grace):
        while self.i < len(self.items):
            kind, value = self.peek()
            if (kind, value) == ("punct", "}"):
                return
            self.i += 1
            if kind == "note" or value == "<":
                self.i -= 1
                self.note(ratio, grace)
            elif value == "|":
                self.end_bar()
            elif kind == "command":
                self.command(value[1:], ratio)
            else:
                raise ValueError(f"Bar {len(self.bars) + 1}: unexpected {value!r}")

    def finger(self):
        """After ^ or _: a digit, \\fing "..." or None."""
        kind, value = self.peek()
        if kind == "number":
            self.i += 1
            return value
        if value == r"\fing":
            self.i += 1
            return self.take("string").strip('"')
        return None

    def note(self, ratio, grace):
        kind, text = self.peek()
        self.i += 1
        if text == "<":
            heads, value, parens = [], "", False
            while self.peek()[1] != ">":
                kind, item = self.peek()
                if kind == "mark":
                    self.i += 1
                    finger = self.finger()
                    if finger is None:
                        raise ValueError(f"Bar {len(self.bars) + 1}: only fingerings may stand inside a chord")
                    heads[-1].fingers.append((finger, "above" if item == "^" else "below"))
                elif item == r"\harmonic":
                    self.i += 1
                    heads[-1].diamond = True
                elif item == r"\parenthesize":
                    self.i += 1
                    parens = True
                else:
                    heads.append(Head(self.take("note")))
                    heads[-1].parens, parens = parens, False
            self.i += 1
            if self.peek()[0] == "number":
                value = self.take()
        else:
            match = re.fullmatch(r"(.*?)(\d*\.*)", text)
            heads, value = [Head(match[1])], match[2]
            heads[0].parens, self.parens = self.parens, False
        note = Note(heads, value, self.value, ratio, grace)
        self.value = (note.number, note.dots)
        note.before, self.pending = self.pending, []
        note.stem = self.stem
        self.bar.append(note)
        while self.i < len(self.items):
            kind, value = self.peek()
            if kind in ("slur", "hairpin"):
                note.marks.append((value, None, None))
            elif kind == "mark":
                side = "above" if value == "^" else "below"
                self.i += 1
                finger = self.finger()
                if finger is not None:
                    note.marks.append(("finger", finger, side))
                    continue
                kind, value = self.peek()
                if kind == "string":
                    note.marks.append(("text", value.strip('"'), side))
                elif value == r"\markup":
                    self.i += 1
                    self.take("command", r"\italic")
                    note.marks.append(("italic", self.peek()[1].strip('"'), side))
                elif value == "(" or kind == "slur" or kind == "command" and value[1:] in POST:
                    note.marks.append((value, None, side))
                else:
                    raise ValueError(f"Bar {len(self.bars) + 1}: bad mark {value!r}")
            elif value == "~":
                note.tie = True
            elif value in ("[", "]", r"\noBeam"):
                note.beam += value
            elif value in ("(", ")") or kind == "command" and value[1:] in POST:
                note.marks.append((value, None, None))
            else:
                break
            self.i += 1

    def tremolo(self, ratio):
        """\\repeat tremolo 4 { c64 e } : two notes, each written with the whole length."""
        self.take("word", "tremolo")
        count = int(self.take())
        first = len(self.bar)
        self.notes_in(None, None)
        pair = self.bar[first:]
        if len(pair) != 2 or pair[0].dots or pair[1].dots or pair[0].number != pair[1].number or ratio:
            raise ValueError(f"Bar {len(self.bars) + 1}: a tremolo needs two equal notes")
        total = 2 * count * pair[0].length
        dots = 1 if total.numerator == 3 else 0
        number = (total * F(2, 3) if dots else total).denominator
        strokes = pair[0].number.bit_length() - max(number, 4).bit_length()
        for note, kind in zip(pair, ("start", "stop")):
            note.number, note.dots, note.length, note.tremolo = number, dots, total / 2, (strokes, kind)
            note.ratio = (2, 1)
        if number >= 8:
            pair[0].beam += "["
            pair[1].beam += "]"

    def command(self, name, ratio):
        if name in ("grace", "slashedGrace"):
            saved = self.value
            self.notes_in(None, name)
            self.value = saved
        elif name == "afterGrace":
            self.note(ratio, None)
            saved = self.value
            self.notes_in(None, "grace")
            self.value = saved
        elif name == "tuplet":
            numbers = tuple(int(x) for x in self.take("fraction").split("/"))
            span = F(1, int(self.take())) if self.peek()[0] == "number" else None
            self.notes_in(numbers, None, span)
        elif name == "breathe":  # stands after its note, not on it
            self.bar[-1].marks.append((r"\breathe", None, None))
        elif name == "repeat":
            self.tremolo(ratio)
        elif name == "ending":
            self.pending.append(("ending", self.take("string").strip('"')))
        elif name == "endingStop":
            self.bars[-1].ending_stop = True
        elif name == "clef":
            self.pending.append(("clef", self.take()))
        elif name == "key":
            tonic, mode = self.take("note"), self.take("command")
            self.new_key = FIFTHS[tonic] - (3 if mode == r"\minor" else 0)
        elif name in ("time", "hiddenTime"):
            text = self.take("fraction")
            self.nominal = F(text)
            self.new_time = (text, name == "time")
        elif name == "partial":
            text = self.take("number")
            self.partial = F(1, int(text.rstrip("."))) * (2 - F(1, 2 ** text.count(".")))
        elif name == "barLength":
            self.nominal = F(self.take("fraction"))
        elif name == "continueBar":
            self.continued = True
        elif name == "numericTimeSignature":
            self.numeric = True
        elif name == "tempo":
            text = self.take("string").strip('"')
            if self.bars or self.bar:
                self.pending.append(("mark", text))
            else:
                self.title = text
        elif name == "mark":
            for word in (r"\markup", r"\small", r"\bold"):
                self.take("command", word)
            self.pending.append(("mark", self.take("string").strip('"')))
        elif name == "bar":
            self.end_bar(BARS[self.take("string").strip('"')])
        elif name in ("break", "pageBreak", "sheetBreak", "sheetPage"):  # sheet...: for MuseScore only
            self.start = "page" if name in ("pageBreak", "sheetPage") else "system"
        elif name == "ottava":
            self.pending.append(("ottava", self.take("number")))
        elif name == "plainTriplets":
            self.numbers = False
        elif name == "parenthesize":
            self.parens = True
        elif name == "numberedTriplets":
            self.numbers = True
        elif name in SPANS:
            self.pending.append((name, self.take("string").strip('"')))
        elif name in STEMS:
            self.stem = STEMS[name]
        elif name not in LAYOUT:
            raise ValueError(f"Bar {len(self.bars) + 1}: unsupported command \\{name}")


def words(direction, text, **style):
    el(el(direction, "direction-type"), "words", text, **style)


def set_beams(notes, time):
    """Beam by beat, plain eighths by half bar in 4/4. [, ] and \\noBeam override."""
    beats, unit = (int(x) for x in time.split("/"))
    beat = F(3, 8) if unit == 8 and beats % 3 == 0 else F(1, 4)
    half = F(1, 2) if time in ("4/4", "2/2") else beat
    if time == "3/4":
        half = F(3, 4)
    plain = {}
    for note in notes:
        if not note.grace:
            key = note.at // half
            plain[key] = plain.get(key, True) and note.number <= 8 and not note.ratio and not note.dots
    groups, current, manual, last = [], None, False, None
    for note in notes:
        if r"\noBeam" in note.beam:
            current, last = None, None
            continue
        if note.silent and not manual or note.number < 8 or (manual is False and current and note.has(None)):
            if not note.grace and not manual:
                current, last = None, None
            continue
        if "[" in note.beam:
            manual, current = True, []
            groups.append(current)
        elif manual:
            pass
        else:
            key = "grace" if note.grace else (
                ("half", note.at // half) if plain[note.at // half] else ("beat", note.at // beat))
            if note.grace and last != "grace" or not note.grace and key != last:
                current = []
                groups.append(current)
            last = key
        if manual and bool(current) and current[0].grace != note.grace:
            continue  # a grace note inside a manual beam
        if not note.silent:
            current.append(note)
        if "]" in note.beam:
            manual, current, last = False, None, None
    for group in groups:
        if len(group) < 2:
            continue
        levels = [{8: 1, 16: 2, 32: 3, 64: 4, 128: 5}[n.number] for n in group]
        for index, note in enumerate(group):
            for level in range(1, levels[index] + 1):
                left = index > 0 and levels[index - 1] >= level
                right = index + 1 < len(group) and levels[index + 1] >= level
                note.beams.append("continue" if left and right else "end" if left else "begin" if right else
                                  "backward hook" if index else "forward hook")


def carry_trills(readers):
    """A plain trill keeps the sign of an earlier trill on the same note in its bar.
    MuseScore does not know that and must be given the sign again."""
    for reader in readers:
        for bar in reader.bars:
            signs = {}
            for note in bar.notes:
                for i, mark in enumerate(note.marks):
                    if mark[0] in TRILLS:
                        head = max(note.heads, key=lambda h: h.pitch)
                        if TRILLS[mark[0]] is not None:
                            signs[head.step, head.octave] = mark[0]
                        elif mark[0] in (r"\trill", r"\trillParen") and (head.step, head.octave) in signs:
                            note.marks[i] = (signs[head.step, head.octave], *mark[1:])


def set_accidentals(readers):
    """Decide printed accidentals over all voices together, as LilyPond does for a staff."""
    fifths, held, up = 0, [set() for _ in readers], [0 for _ in readers]
    for index in range(len(readers[0].bars)):
        for reader in readers:
            if reader.bars[index].key is not None:
                fifths = reader.bars[index].key
        order = sorted(((n.at, 0 if n.grace else 1, v, i) for v, r in enumerate(readers)
                        for i, n in enumerate(r.bars[index].notes)))
        # A turn after a trill comes last in its bar; keep it behind the trilled note.
        order.sort(key=lambda x: (x[0], x[1], x[2], x[3]))
        seen = {}
        for _, _, voice, i in order:
            note = readers[voice].bars[index].notes[i]
            for kind, value in note.before:
                if kind == "ottava":
                    up[voice] = int(value)  # signs count by staff line, also under 8va
            for head in note.heads:
                if head.pitch is None:
                    continue
                step = head.step.upper()
                default = 1 if step in SHARPS[:max(fifths, 0)] else -1 if step in FLATS[:max(-fifths, 0)] else 0
                head.tied = not note.grace and head.pitch in held[voice]
                if head.tied:
                    held[voice][head.pitch].ties = True  # in a chord only the notes that go on
                line = head.octave - up[voice]
                head.staff_pitch = head.pitch - 12 * up[voice]
                changed = head.alter != seen.get((step, line), default) and not head.tied
                # Preserve editorial reminders, including repeated and grace-note signs.
                head.sign = SIGNS[head.alter] if changed or head.force else None
                if not head.tied:
                    seen[step, line] = head.alter
            if not note.grace:
                held[voice] = {h.pitch: h for h in note.heads} if note.tie else {}


def place_rests(readers):
    """Move rests out of the way where three voices share a bar; MuseScore only does it for two."""
    clef = "treble"
    for index in range(len(readers[0].bars)):
        bars = [r.bars[index].notes for r in readers]
        crowded = sum(any(n.heads[0].step != "s" for n in notes) for notes in bars) > 2
        for note in bars[0]:
            clef = next((value for kind, value in note.before if kind == "clef"), clef)
        if not crowded:
            continue
        line = {"treble": 30, "alto": 24}[clef]  # bottom line, counted in steps from C0
        for voice, notes in enumerate(bars):
            for note in (n for n in notes if n.heads[0].step == "r" and n.stem):
                others = [7 * h.octave + "cdefgab".index(h.step) for other in bars if other is not notes
                          for n in other if h_overlap(n, note) for h in n.heads if h.pitch]
                note.place = (min([line + 1] + [o - 4 for o in others]) if note.stem == "down" else
                              max([line + 7] + [o + 4 for o in others]))
                if note.stem == "up" and any(n.has(r"\upbow", r"\downbow") and h_overlap(n, note)
                                             for other in bars for n in other):
                    note.place += 4  # above the bow sign


def h_overlap(one, two):
    return not one.grace and one.at < two.at + two.length and two.at < one.at + one.length


class Writer:
    """Write one voice of one bar into a measure, carrying open spans between bars."""

    def __init__(self, voice, title):
        self.voice, self.title, self.crowded = voice, title, False
        self.open_slurs = 0
        self.spans, self.wave, self.slide, self.ottava = [], False, False, None
        self.size = 8
        self.end = None
        self.divisions = DIVISIONS

    def direction(self, side, parent=None):
        node = ET.Element("direction", placement=side) if parent is None else el(parent, "direction", placement=side)
        return node

    def finish(self, direction):
        if self.voice > 1:
            el(direction, "voice", self.voice)
        return direction

    def shift(self, kind):
        direction = self.direction("above")
        el(el(direction, "direction-type"), "octave-shift", type=kind, size=self.size, number=self.voice)
        return self.finish(direction)

    def marks(self, measure, note, line_text):
        after, wedge = [], 1 + 2 * (self.voice - 1)
        for name, text, side in note.marks:
            bare = name.lstrip("\\")
            if name in ("text", "italic"):
                direction = self.direction(side, measure)
                words(direction, text, **({"font_style": "italic"} if name == "italic" else {}))
                self.finish(direction)
            elif bare == "segno":
                direction = self.direction(side or "above", measure)
                el(el(direction, "direction-type"), "segno")
                self.finish(direction)
            elif bare in DYNAMICS or name in (r"\<", r"\>", r"\!"):
                if "wedge" in self.spans:  # any new sign ends an open hairpin, as in LilyPond
                    self.spans.remove("wedge")
                    direction = self.direction("below")
                    el(el(direction, "direction-type"), "wedge", type="stop", number=wedge)
                    (after if name == r"\!" else measure).append(self.finish(direction))
                if bare in DYNAMICS:
                    direction = self.direction(side or "below", measure)
                    el(el(el(direction, "direction-type"), "dynamics"), bare)
                    self.finish(direction)
                elif name != r"\!":
                    self.spans.append("wedge")
                    measure.extend(after)
                    after = []
                    direction = self.direction(side or "below", measure)
                    el(el(direction, "direction-type"), "wedge",
                       type="crescendo" if name == r"\<" else "diminuendo", number=wedge)
                    self.finish(direction)
            elif name == r"\startTextSpan":
                if not line_text:
                    raise ValueError(r"\startTextSpan needs \onString, \spanBelow or \hold before its note")
                kind, value = line_text
                shape, side = SPANS[kind]
                direction = self.direction(side, measure)
                words(direction, f"({value})" if kind == "holdParen" else value, font_weight="bold", font_size=8)
                extra = {"line_end": "none", "line_type": "solid"} if shape == "bracket" else {}
                el(el(direction, "direction-type"), shape, type="start", number=wedge + 1, **extra)
                self.finish(direction)
                self.spans.append((shape, side))
            elif name == r"\stopTextSpan":
                span = next(s for s in self.spans if isinstance(s, tuple))
                self.spans.remove(span)
                direction = self.direction(span[1])
                extra = {"line_end": "none"} if span[0] == "bracket" else {}
                el(el(direction, "direction-type"), span[0], type="stop", number=wedge + 1, **extra)
                after.append(self.finish(direction))
        return after

    def notations(self, note, index, head):
        node = ET.Element("notations")
        if head.tied:
            el(node, "tied", type="stop")
        if head.ties:
            el(node, "tied", type="start")
        groups = {"ornaments": [], "technical": [], "articulations": []}
        groups["technical"] += [("fingering", text, side) for text, side in head.fingers]
        if index == 0:
            if note.has(r"\laissezVibrer"):
                el(node, "tied", type="let-ring")
            for name, _, side in note.marks:
                if name in ("(", ")", r"\=1(", r"\=1)", r"\=2(", r"\=2)"):
                    # A slur the lower voice ends but did not start comes from the upper voice.
                    self.open_slurs += 1 if name[-1] == "(" else -1
                    crossing = self.open_slurs < 0
                    self.open_slurs = max(self.open_slurs, 0)
                    el(node, "slur", type="start" if name[-1] == "(" else "stop",
                       number=1 if crossing else 4 + self.voice if "=2" in name else (2 if "=" in name else 1) + 2 * (self.voice - 1),
                       **({"placement": side} if side else {}))
            if self.slide:
                el(node, "slide", type="stop", number=1)
            self.slide = note.has(r"\glissando")
            if self.slide:
                el(node, "slide", type="start", number=1, line_type="solid")
            if note.tuplet_start:
                el(node, "tuplet", type="start", number=1, bracket="no",
                   show_number="actual" if note.show_number else "none")
            if note.tuplet_stop:
                el(node, "tuplet", type="stop", number=1)
            if note.tremolo:
                groups["ornaments"].append(("tremolo", *note.tremolo))
            for name, text, side in note.marks:
                bare = name.lstrip("\\")
                if name in TRILLS:
                    groups["ornaments"].append(("trill-mark", None, side))
                    if TRILLS[name] is not None:
                        groups["ornaments"].append(("accidental-mark", SIGNS[TRILLS[name]], None))
                    if bare == "startTrillSpan":
                        groups["ornaments"].append(("wavy-line", "start", None))
                elif bare in ORNAMENTS:
                    groups["ornaments"].append((ORNAMENTS[bare], None, side))
                elif bare in TECHNICAL:
                    groups["technical"].append((TECHNICAL[bare], None, side))
                elif name == "finger":
                    groups["technical"].append(("fingering", text, side))
                elif bare in ARTICULATIONS:
                    groups["articulations"].append((ARTICULATIONS[bare], None, side))
            if self.wave and not note.grace and not note.has(r"\startTrillSpan"):
                groups["ornaments"].append(("wavy-line", "stop", None))
                self.wave = False
            self.wave = self.wave or note.has(r"\startTrillSpan")
        for group, members in groups.items():
            if members:
                holder = el(node, group)
                for tag, text, side in members:
                    if tag == "tremolo":
                        el(holder, tag, text, type=side)
                    elif tag == "wavy-line":
                        el(holder, tag, type=text, number=1)
                    else:
                        child = el(holder, tag, text, **({"placement": side} if side else {}))
                        if tag == "harmonic":
                            el(child, "natural")
        if index == 0 and note.has(r"\fermata"):
            el(node, "fermata", type="upright")
        if note.has(r"\arpeggio"):
            el(node, "arpeggiate")
        return node

    def bar(self, measure, bar, first):
        for place, note in enumerate(bar.notes):
            line_text = None
            for kind, value in note.before:
                if kind == "clef":
                    attributes = measure.find("attributes") if note.at == 0 and self.voice == 1 else None
                    if attributes is None:
                        attributes = el(measure, "attributes")
                    clef = el(attributes, "clef")
                    el(clef, "sign", CLEFS[value][0]), el(clef, "line", CLEFS[value][1])
                elif kind == "mark":
                    words(self.direction("above", measure), value, font_weight="bold")
                elif kind == "ottava":
                    if self.ottava is not None and value == "0":
                        self.ottava.append(self.shift("stop"))  # belongs right after the last shifted note
                    elif value in "12":
                        self.size = 8 * int(value) - (value == "2")
                        measure.append(self.shift("down"))
                elif kind not in ("repeat", "ending"):
                    line_text = (kind, value)
            if first and place == 0 and self.title:
                direction = el(measure, "direction", placement="above", system="only-top")
                words(direction, self.title, font_weight="bold")
                speed = next((v for k, v in (("Adagio", 60), ("Grave", 48), ("Andante", 72), ("Moderato", 96),
                                             ("Allegretto", 104), ("Allegro", 112), ("Vivace", 126), ("Marcia", 104))
                              if self.title.startswith(k)), 96)
                el(direction, "sound", tempo=speed)
            after = self.marks(measure, note, line_text)
            duration = note.length * self.divisions
            if duration.denominator != 1:
                raise ValueError(f"Cannot express length {note.length}")
            if note.heads[0].step == "s" and not note.ratio:
                el(el(measure, "forward"), "duration", int(duration))
                if self.voice > 1:
                    el(measure[-1], "voice", self.voice)
                measure.extend(after)
                continue
            for index, head in enumerate(note.heads):
                # A spacer inside a tuplet becomes a hidden rest: a tuplet with a gap breaks MuseScore.
                node = el(measure, "note", **({"print_object": "no"} if head.step == "s" else {}))
                if note.grace:
                    el(node, "grace", slash="yes" if note.grace == "slashedGrace" else "no")
                if index:
                    el(node, "chord")
                if head.step in "rs":
                    rest = el(node, "rest")
                    if note.place:
                        el(rest, "display-step", "CDEFGAB"[note.place % 7]), el(rest, "display-octave", note.place // 7)
                else:
                    pitch = el(node, "pitch")
                    el(pitch, "step", head.step.upper())
                    if head.alter:
                        el(pitch, "alter", head.alter)
                    el(pitch, "octave", head.octave)
                if not note.grace:
                    el(node, "duration", int(duration))
                if head.tied:
                    el(node, "tie", type="stop")
                if head.ties:
                    el(node, "tie", type="start")
                el(node, "voice", self.voice)
                el(node, "type", TYPES[note.number])
                for _ in range(note.dots):
                    el(node, "dot")
                if head.sign:
                    el(node, "accidental", head.sign, **({"parentheses": "yes"} if head.force == "?" else {}))
                if note.ratio:
                    ratio = el(node, "time-modification")
                    el(ratio, "actual-notes", note.ratio[0]), el(ratio, "normal-notes", note.ratio[1])
                if self.crowded and note.stem and not note.silent and note.number > 1:
                    el(node, "stem", note.stem)
                if head.diamond:
                    el(node, "notehead", "diamond", filled="no")
                elif head.parens:
                    el(node, "notehead", "normal", parentheses="yes")
                if index == 0:
                    for level, value in enumerate(note.beams, 1):
                        el(node, "beam", value, number=level)
                notations = self.notations(note, index, head)
                if len(notations):
                    node.append(notations)
            measure.extend(after)
            self.ottava = measure


def build(book, instrument, number, readers, size, bowings) -> ET.Element:
    label, sound, program = INSTRUMENTS[instrument]
    score = ET.Element("score-partwise", version="4.0")
    title = book.score(instrument, number)[0] + (" · Bowings" if bowings else "")
    el(el(score, "work"), "work-title", title)
    info = el(score, "identification")
    el(info, "creator", book.composer, type="composer")
    el(info, "creator", book.editors[instrument], type="arranger")
    defaults = el(score, "defaults")
    scaling = el(defaults, "scaling")
    millimetres = size * 25.4 / 72.27
    el(scaling, "millimeters", f"{millimetres:.4f}")
    el(scaling, "tenths", 40)
    tenths = lambda mm: f"{mm * 40 / millimetres:.2f}"
    page = el(defaults, "page-layout")
    el(page, "page-height", tenths(297))
    el(page, "page-width", tenths(210))
    for side, left, right in (("odd", 17, 11), ("even", 11, 17)):
        margins = el(page, "page-margins", type=side)
        for name, value in (("left", left), ("right", right), ("top", 10), ("bottom", 12)):
            el(margins, f"{name}-margin", tenths(value))
    part = el(el(score, "part-list"), "score-part", id="P1")
    el(part, "part-name", label, print_object="no")
    sounding = el(part, "score-instrument", id="P1-I1")
    el(sounding, "instrument-name", label), el(sounding, "instrument-sound", sound)
    el(el(part, "midi-instrument", id="P1-I1"), "midi-program", program)
    music = el(score, "part", id="P1")

    main = readers[0]
    main.spacing = None if bowings else getattr(book, "measure_spacing", {}).get(instrument, {}).get(number)
    for reader in readers[1:]:
        if [b.length for b in reader.bars] != [b.length for b in main.bars]:
            wrong = next((i for i, (a, b) in enumerate(zip(main.bars, reader.bars), 1) if a.length != b.length), "end")
            raise ValueError(f"Voices have {len(main.bars)} and {len(reader.bars)} bars; first difference at {wrong}")
    carry_trills(readers)
    set_accidentals(readers)
    place_rests(readers)
    writers = [Writer(v, main.title if v == 1 else None) for v, _ in enumerate(readers, 1)]
    # Runs of 13 or 37 notes need a finer grid than the shared one.
    divisions = lcm(DIVISIONS, *(8 * n.ratio[0] for r in readers for b in r.bars for n in b.notes if n.ratio))
    for writer in writers:
        writer.crowded, writer.divisions = len(readers) > 2, divisions
    ending = None
    time, offset = "4/4", 0 if main.bars[0].pickup else 1
    for index, bar in enumerate(main.bars):
        offset -= bar.continued
        measure = el(music, "measure", number=index + offset,
                     **({"implicit": "yes"} if bar.pickup or bar.continued else {}))
        if bar.start:
            el(measure, "print", **{f"new_{bar.start}": "yes"})
        if index == 0 or bar.key is not None or bar.time:
            attributes = el(measure, "attributes")
            if index == 0:
                el(attributes, "divisions", divisions // 4)
            if bar.key is not None:
                el(el(attributes, "key"), "fifths", bar.key)
            if bar.time:
                time, visible = bar.time
                node = el(attributes, "time", **({} if visible else {"print_object": "no"}),
                          **({"symbol": "common"} if time == "4/4" and visible and not main.numeric else {}))
                el(node, "beats", time.split("/")[0]), el(node, "beat-type", time.split("/")[1])
        # A turn at the end of a bar belongs to the voice written last, or MuseScore gives it to the next one.
        order = sorted(zip(readers, writers), key=lambda pair: bool(pair[0].bars[index].notes[-1].grace))
        for place, (reader, writer) in enumerate(order):
            if place:
                el(el(measure, "backup"), "duration", int(bar.length * divisions))
            set_beams(reader.bars[index].notes, time)
            writer.bar(measure, reader.bars[index], index == 0)
        repeat = any(("repeat", None) in n.before for n in bar.notes)
        opened = next((v for n in bar.notes for k, v in n.before if k == "ending"), None)
        ending = opened or ending
        if repeat or opened:
            line = ET.Element("barline", location="left")
            if repeat:
                el(line, "bar-style", "heavy-light")
            if opened:
                el(line, "ending", opened, number=opened.rstrip("."), type="start")
            if repeat:
                el(line, "repeat", direction="forward")
            measure.insert(0, line)
        if bar.line != "regular" or bar.ending_stop:
            line = el(measure, "barline", location="right")
            el(line, "bar-style", "light-heavy" if bar.line == "backward" else bar.line)
            if bar.ending_stop:
                el(line, "ending", number=ending.rstrip("."), type="stop")
            if bar.line == "backward":
                el(line, "repeat", direction="backward")
    for writer in writers:
        if writer.spans:
            raise ValueError(f"Unclosed {writer.spans} in {instrument} {number}")
    return score


def signature(root) -> list:
    """Every note with its notation, bar by bar, for comparison.

    A slur, finger or accidental that the import drops or adds shows up here.
    """
    result, marks, start, divisions = [], [], F(0), 1
    for measure in root.iter("measure"):
        now, longest, row, last, graces = F(0), F(0), [], F(0), 0
        for node in measure:
            divisions = int(node.findtext("divisions", str(divisions)))
            length = F(int(node.findtext("duration", "0")), divisions * 4)
            if node.tag == "backup":
                now -= length
            elif node.tag == "forward":
                now += length
            elif node.tag == "note":
                chord = node.find("chord") is not None
                grace = node.find("grace") is not None
                onset = last if chord else now
                graces = 0 if not grace else graces + (not chord)
                pitch, ratio = node.find("pitch"), node.find("time-modification")
                midi = -1 if pitch is None else 12 * (int(pitch.findtext("octave")) + 1) + STEPS[
                    pitch.findtext("step")] + int(float(pitch.findtext("alter", "0")))
                if not (midi == -1 and node.get("print-object") == "no"):
                    row.append((onset, node.findtext("voice"), graces, midi, node.findtext("type"),
                                len(node.findall("dot")), ratio.findtext("actual-notes") if ratio is not None else "",
                                any(t.get("type") == "start" for t in node.iter("tie")),
                                sorted(f.text or "" for f in node.iter("fingering")),
                                node.findtext("accidental", "") + "()" * (node.find("accidental[@parentheses='yes']") is not None)))
                    extra = sorted([f"slur {s.get('type')}" for s in node.iter("slur")] + [
                        TURNED.get(a.get("smufl"), a.tag) for g in node.iter("articulations") for a in g] + [
                        a.tag for a in node.iter() if a.tag in (
                            "trill-mark", "up-bow", "down-bow", "harmonic", "fermata", "tremolo", *ORNAMENTS.values())] + [
                        f"trill {a.text}" for a in node.iter("accidental-mark")])
                    if extra:
                        row.append((onset, node.findtext("voice"), graces, 999, *extra))
                if not chord:
                    last = now
                    now += length
            longest = max(longest, now)
            at = start + now
            # MuseScore does not write back an end inside a septuplet, which is between ticks.
            if (at * 1920).denominator == 1:
                marks += [(float(at), w.get("type")) for w in node.iter("wedge")]
            marks += [(float(at), d.tag) for group in node.iter("dynamics") for d in group]
        start += longest
        # Rank the onsets: MuseScore rounds septuplets to its ticks.
        ranks, previous = {}, F(-1)
        for onset in sorted({x[0] for x in row}):
            ranks[onset] = ranks.get(previous, 0) + (onset - previous > F(1, 300))
            previous = onset
        result.append(sorted(((ranks[x[0]], *x[1:]) for x in row), key=repr))
    return result + [sorted(marks)]


def repair(score: Path, readers, pattern) -> None:
    """Restore what MuseScore 4.7 loses or invents while importing MusicXML."""
    main = readers[0]
    with ZipFile(score) as archive:
        files = {name: archive.read(name) for name in archive.namelist()}
    name = next(n for n in files if n.endswith(".mscx"))
    root = ET.fromstring(files[name])
    bars = list(root.iter("Measure"))
    starts = [F(0)]
    for bar in main.bars:
        starts.append(starts[-1] + bar.length)

    # A slur that ends on a grace note after a trill has no end in the file. Write it on
    # the turn's last note. After-graces are stored in reverse, hence the first in the file.
    for index, bar in enumerate(bars):
        for voice, layer in enumerate(bar.findall("voice")):
            for slur in layer.findall(".//Spanner[@type='Slur']"):
                place = slur.find("next/location")
                if place is None or place.find("grace") is None:
                    continue
                count = int(place.findtext("measures", "0"))
                chords = list(bars[index + count].findall("voice")[voice].iter("Chord"))
                after = [any(n.tag.startswith("grace") and n.tag.endswith("after") for n in c) for c in chords]
                # The first of each turn only: a bar can hold several slurred turns.
                chord = next((c for i, c in enumerate(chords) if after[i] and not (i and after[i - 1])
                              and c.find("Spanner[@type='Slur']/prev") is None), None)
                if chord is None:  # two slurs that end on the same turn
                    chord = next((c for i, c in reversed(list(enumerate(chords)))
                                  if after[i] and not (i and after[i - 1])), None)
                if chord is None:
                    continue
                spanner = ET.Element("Spanner", type="Slur")
                location = el(el(spanner, "prev"), "location")
                if count:
                    el(location, "measures", -count)
                fraction = place.findtext("fractions")
                if fraction:
                    el(location, "fractions", str(-F(fraction)))
                chord.insert(list(chord).index(chord.find("Note")), spanner)

    # Bars plus a fraction that is no whole number of ticks (septuplets) do not add up on
    # reading. One fraction for the whole distance does.
    for index, bar in enumerate(bars):
        for location in bar.findall(".//Spanner[@type='Slur']/*/location"):
            count, fraction = location.find("measures"), location.find("fractions")
            if count is not None and fraction is not None and (F(fraction.text) * 1920).denominator > 1:
                fraction.text = str(F(fraction.text) + starts[index + int(count.text)] - starts[index])
                location.remove(count)

    # Keep placed rests where they are; collision avoidance pushes them into other voices.
    for rest in root.iter("Rest"):
        if rest.find("offset") is not None:
            rest.insert(0, ET.Element("autoplace"))
            rest[0].text = "0"

    # Nor does it hide a time signature.
    for bar, source in zip(bars, main.bars):
        if source.time and not source.time[1]:
            for sign in bar.iter("TimeSig"):
                sign.insert(0, ET.Element("visible"))
                sign[0].text = "0"
                el(sign, "showCourtesySig", 0)

    # The importer ignores show-number="none".
    shown = [n.show_number for i in range(len(main.bars)) for r in readers
             for n in r.bars[i].notes if n.tuplet_start]
    tuplets = [t for bar in bars for t in bar.iter("Tuplet")]
    if len(tuplets) == len(shown):
        for tuplet, visible in zip(tuplets, shown):
            if not visible:
                el(tuplet, "numberType", 2)
                el(tuplet, "bracketType", 2)
    elif not all(shown):
        raise ValueError(f"{len(shown)} tuplets became {len(tuplets)}")

    # The importer ignores an accidental above the trill. Store it as the trill's interval.
    for bar, *layers in zip(bars, *(r.bars for r in readers)):
        for layer, voice in zip(bar.findall("voice"), layers):
            trills = [n for n in voice.notes if n.has(*TRILLS)]
            ornaments = [o for o in layer.iter("Ornament") if "rill" in o.findtext("subtype", "")]
            for ornament, note in zip(ornaments, trills):
                if any(m[0] in TRILLS and m[2] == "below" for m in note.marks):
                    el(ornament, "direction", "down")
                alter = next(TRILLS[m[0]] for m in note.marks if m[0] in TRILLS)
                if alter is None:
                    # It repeats the trilled note's own sign on the trill if the import marked
                    # that sign as set by hand. The sign is needed anyway, so unmark it.
                    chord = next(c for c in layer.iter("Chord") if ornament in list(c))
                    for sign in [ornament, *chord.iter("Note")]:
                        for accidental in sign.findall("Accidental"):
                            if sign is ornament:
                                sign.remove(accidental)
                            elif accidental.find("role") is not None:
                                accidental.remove(accidental.find("role"))
                    continue
                head = max(note.heads, key=lambda h: h.pitch)
                step = "CDEFGAB".index(head.step.upper())
                above = 12 * (step == 6) + STEPS["CDEFGAB"[(step + 1) % 7]] + alter
                size = above - STEPS[head.step.upper()] - head.alter
                interval = ET.Element("intervalAbove")
                interval.text = "second," + {0: "diminished", 1: "minor", 2: "major", 3: "augmented"}[size]
                ornament.insert(0, interval)
                show = ET.Element("ornamentShowAccidental")
                show.text = "2"
                ornament.insert(1, show)

    # User accidentals on ornaments and repeated notes are discarded during import.
    # Restore them on the native note, using pitch and occurrence within the voice.
    names = {-2: "DoubleFlat", -1: "Flat", 0: "Natural", 1: "Sharp", 2: "DoubleSharp"}
    for bar, *layers in zip(bars, *(r.bars for r in readers)):
        for layer, voice in zip(bar.findall("voice"), layers):
            if not any(h.force for n in voice.notes for h in n.heads):
                continue
            targets = {}
            after = []
            ordered = []
            for chord in layer.findall("Chord"):
                if any(t.tag.startswith("grace") and t.tag.endswith("after") for t in chord):
                    after.append(chord)
                else:
                    ordered.append(chord)
                    if not any(t.tag in ("acciaccatura", "appoggiatura") or t.tag.startswith("grace") for t in chord):
                        ordered.extend(reversed(after))
                        after.clear()
            for chord in ordered:
                grace = any(t.tag.startswith("grace") or t.tag in ("acciaccatura", "appoggiatura") for t in chord)
                for node in chord.findall("Note"):
                    targets.setdefault((grace, int(node.findtext("pitch"))), []).append(node)
            for note in voice.notes:
                for head in note.heads:
                    if head.pitch is None:
                        continue
                    candidates = targets.get((bool(note.grace), head.staff_pitch), [])
                    if not candidates:
                        if head.force:
                            raise ValueError(f"Missing pitch {head.pitch} in measure {bars.index(bar)+1}")
                        continue
                    node = candidates.pop(0)
                    if head.force and node.find("Accidental") is not None and node.find("Accidental/role") is None:
                        node.find("Accidental").insert(0, ET.fromstring("<role>1</role>"))
                    if head.force and node.find("Accidental") is None:
                        accidental = ET.Element("Accidental")
                        el(accidental, "role", 1)
                        el(accidental, "subtype", "accidental" + names[head.alter])
                        node.insert(1, accidental)
                    if head.force == "?" and node.find("Accidental/bracket") is None:
                        node.find("Accidental").insert(0, ET.fromstring("<bracket>1</bracket>"))

    # The importer drops the inner slur on a pair of after-graces.
    # Native after-graces are indexed in reverse order on their parent chord.
    for bar, *layers in zip(bars, *(r.bars for r in readers)):
        for layer, voice in zip(bar.findall("voice"), layers):
            graces = [c for c in layer.findall("Chord") if any(t.tag.startswith("grace") for t in c)]
            source = [n for n in voice.notes if n.grace]
            if len(source) != 2 or len(graces) != 2 or not source[0].has(r"\=1(") or not source[1].has(r"\=1)"):
                continue
            if not all(any(t.tag.endswith("after") for t in c) for c in graces):
                continue
            end, start = graces
            if start.find("Spanner[@type='Slur']/next") is None:
                for chord, side, index in [(start, "next", 0), (end, "prev", 1)]:
                    span = ET.Element("Spanner", type="Slur")
                    if side == "next":
                        el(el(span, "Slur"), "direction", "down")
                    el(el(el(span, side), "location"), "grace", index)
                    chord.insert(1, span)

    # Leave space for the return instruction before the final barline.
    for expression in root.iter("Expression"):
        text = "".join(expression.find("text").itertext()) if expression.find("text") is not None else ""
        if text.startswith("D.C."):
            expression.insert(0, ET.Element("offset", x="-10" if len(text) >= 16 else "-7", y="0"))

    files[name] = ET.tostring(root, encoding="utf-8", xml_declaration=True)
    # Number the first line too. Bowing examples carry their own numbers.
    style = ET.fromstring(files["score_style.mss"])
    for tag, value in (("showMeasureNumber", int(not pattern)), ("showMeasureNumberOne", 1),
                       ("measureNumberSystem", 1)):
        node = style.find(f"Style/{tag}")
        if node is None:
            node = el(style.find("Style"), tag)
        node.text = str(value)
    if getattr(main, "spacing", None):
        style.find("Style/measureSpacing").text = str(main.spacing)
    files["score_style.mss"] = ET.tostring(style, encoding="utf-8", xml_declaration=True)
    with ZipFile(score, "w", ZIP_DEFLATED) as archive:
        for key, data in files.items():
            archive.writestr(key, data)


def fix_trill_signs(score: Path, source, exported) -> bool:
    """Use the plain tr symbol only where MuseScore printed an unrequested sign.

    Re-export the corrected score before comparing signatures.
    Keep native ornaments and their interval playback everywhere else.
    """
    def trills(measure, voice):
        return [n for n in measure.iter("note") if n.findtext("voice", "1") == str(voice)
                and n.find(".//trill-mark") is not None]

    if exported.find(".//accidental-mark") is None:
        return False
    with ZipFile(score) as archive:
        files = {name: archive.read(name) for name in archive.namelist()}
    name = next(n for n in files if n.endswith(".mscx"))
    root = ET.fromstring(files[name])
    changed = False
    for bar, original, back in zip(root.findall("Score/Staff/Measure"),
                                   source.iter("measure"), exported.iter("measure"), strict=True):
        for v, layer in enumerate(bar.findall("voice"), 1):
            before, after = trills(original, v), trills(back, v)
            native = [o for o in layer.iter("Ornament") if o.findtext("subtype") == "ornamentTrill"]
            if len(before) != len(native) or len(after) != len(native):
                continue
            for note, result, ornament in zip(before, after, native):
                if (note.find(".//accidental-mark") is None and note.find(".//wavy-line") is None
                        and result.find(".//accidental-mark") is not None):
                    ornament.tag = "Articulation"
                    changed = True
    if changed:
        files[name] = ET.tostring(root, encoding="utf-8", xml_declaration=True)
        with ZipFile(score, "w", ZIP_DEFLATED) as archive:
            for key, data in files.items():
                archive.writestr(key, data)
    return changed


def blocks(path: Path) -> dict[str, list[Reader]]:
    """Scores in one file: "violin-38" with its optional -lower and -middle voices, and "-bowings"."""
    found = dict(re.findall(r'(?ms)^"([\w-]+)" = \\absolute \{\n(.*?)^\}', path.read_text()))
    result = {}
    for name in found:
        if not name.endswith(VOICES[1:]):
            result[name] = [Reader(found[name + v]) for v in VOICES if name + v in found]
    return result


def compare(wanted, found, name):
    problems = [f"{name} bar {i}: source {a} / MuseScore {b}" for i, (x, y) in enumerate(zip(wanted, found), 1)
                if x != y
                for a, b in [([v for v in x if x.count(v) > y.count(v)],
                              [v for v in y if y.count(v) > x.count(v)])]]
    if len(wanted) != len(found):
        problems.append(f"{name}: {len(wanted) - 1} bars became {len(found) - 1}")
    return problems


def notes(bars):
    return sum(1 for bar in bars[:-1] for x in bar if x[3] not in (-1, 999))


def check(job):
    """Compare a saved score with its source."""
    book, name, readers = job
    instrument, number, *rest = name.split("-")
    wanted = signature(build(book, instrument, number, readers, SIZES["pattern" if rest else "standard"], bool(rest)))
    work = ROOT / "build" / book.build / "musescore-check" / name
    work.mkdir(parents=True, exist_ok=True)
    back = work / "back.musicxml"
    back.unlink(missing_ok=True)
    musescore.execute(["-o", str(back), str(book.path / "musescore" / book.target(name))], work)
    return name, notes(wanted), compare(wanted, signature(ET.parse(back).getroot()), name)


def export(job):
    book, name, readers = job
    instrument, number, *rest = name.split("-")
    root = build(book, instrument, number, readers, SIZES["pattern" if rest else "standard"], bool(rest))
    work = ROOT / "build" / book.build / "musescore" / name
    work.mkdir(parents=True, exist_ok=True)
    source = work / f"{name}.musicxml"
    ET.indent(root)
    ET.ElementTree(root).write(source, encoding="utf-8", xml_declaration=True)
    target = book.path / "musescore" / book.target(name)
    draft, back = work / "draft.mscz", work / "back.musicxml"
    musescore.execute(["-o", str(draft), str(source)], work)
    repair(draft, readers, bool(rest))
    musescore.execute(["-o", str(back), str(draft)], work)
    readback = ET.parse(back).getroot()
    if fix_trill_signs(draft, root, readback):
        musescore.execute(["-o", str(back), str(draft)], work)
        readback = ET.parse(back).getroot()
    wanted = signature(root)
    problems = compare(wanted, signature(readback), name)
    if not problems:
        target.parent.mkdir(parents=True, exist_ok=True)
        draft.replace(target)
    return name, notes(wanted), problems


def main():
    book = Book(sys.argv[1])
    chosen = [a for a in sys.argv[2:] if a in INSTRUMENTS] or list(book.editors)
    numbers = [a for a in sys.argv[2:] if a.isdigit()]
    checking = "--check" in sys.argv
    jobs, failed, recorded = [], False, book.recorded()
    for path in [p for i in chosen for p in sorted((book.path / "ly" / i).glob("*.ily"))]:
        if not numbers or path.stem in numbers:
            try:
                jobs += [(book, *item) for item in blocks(path).items()]
            except ValueError as error:
                print(f"{path.parent.name}-{path.stem}: {error}")
                failed = True
    if not checking and "--all" not in sys.argv:
        total = len(jobs)
        jobs = [job for job in jobs if recorded.get(book.target(job[1])) != book.state(job[1])]
        print(f"{total - len(jobs)} of {total} scores are up to date")
    with ThreadPoolExecutor(max(3, (os.cpu_count() or 1) // 2)) as pool:
        for name, count, problems in pool.map(check if checking else export, jobs):
            print(f"{name}: {count} notes, " + ("OK" if not problems else f"{len(problems)} differences"))
            for problem in problems[:8]:
                print("   ", problem[:600])
            failed |= bool(problems)
            if not checking and not problems:
                # Save after each score, so an interrupted run keeps what it finished.
                recorded[book.target(name)] = book.state(name)
                book.manifest.write_text(json.dumps(recorded, indent=1, sort_keys=True) + "\n")
    raise SystemExit(failed)


if __name__ == "__main__":
    main()
