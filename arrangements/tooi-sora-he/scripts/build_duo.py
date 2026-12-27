"""Build the violin/viola/piano score: duo_music.py -> MusicXML -> MuseScore, PDFs, MIDI.

Run from the repository root:
    python3 arrangements/tooi-sora-he/scripts/build_duo.py
"""
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from pathlib import Path
from xml.sax.saxutils import escape
from zipfile import ZipFile
import json
import re
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT), str(HERE)]
from scripts.common.musescore import execute  # noqa: E402
import duo_music as music  # noqa: E402

BARS, DIV = 120, 8
OUT = ROOT / "build/tooi-sora-he/duo"
NAME = "tooi-sora-he-violin-viola-piano"
MARKS = dict(zip([9, 17, 27, 35, 47, 52, 60, 68, 76, 87, 95, 107, 113], "ABCDEFGHJKLMN"))
TEMPI = {1: ("Moderato, doloroso", 110), 105: ("poco rit.", 90), 107: ("a tempo", 110), 117: ("rit.", 80)}
TYPES = {F(4): "whole", F(2): "half", F(1): "quarter", F(1, 2): "eighth", F(1, 4): "16th"}
RANGES = {"Violin": (55, 90), "Viola": (48, 81)}
RESTS = {"Violin": {1: 7, 9: 4, 52: 8, 113: 4, 117: 2}, "Viola": {1: 7, 52: 8, 113: 4, 117: 2}}
STEP = dict(c=0, d=2, e=4, f=5, g=7, a=9, b=11)
NOTE = r"[a-g](?:is|es)?[,']*~?"
EVENT = re.compile(rf"(R\*|r|<(?:{NOTE}|\s)+>|{NOTE})(\d+\.?)?(.*)$")
FLAG = re.compile(r"~|\(|\)|->|--|-\.|\\[a-z]+|\\[<>!]|@[A-Za-z_.]+")


def beats(bar):
    return 4 if bar <= 7 else 3


def tokens(text):
    return re.findall(r"<[^<>\\]+>\S*|\S+", text)


def pitch(name):
    step, acc, marks = re.match(r"([a-g])(is|es)?([,']*)", name).groups()
    return step.upper(), {"is": 1, "es": -1}.get(acc, 0), 3 + marks.count("'") - marks.count(",")


def midi(p):
    return 12 * (p[2] + 1) + STEP[p[0].lower()] + p[1]


def parse(phrases):
    """Return {bar: [event]}, checking bar numbers and bar lengths."""
    bars, bar, position, length, pending = {}, 1, F(0), F(1), []
    for start, text in phrases:
        assert (bar, position) == (start, 0), f"phrase {start} starts at {bar}+{position}"
        for token in tokens(text):
            if token == "|":
                assert position in (0, beats(bar - (position == 0))), f"bar {bar}: length {position}"
                if position:
                    bar, position = bar + 1, F(0)
                continue
            if token.startswith("\\"):
                pending.append(token[1:])
                continue
            head, dur, tail = EVENT.match(token).groups()
            if head == "R*":
                for _ in range(int(dur)):
                    bars[bar] = [dict(at=F(0), dur=F(beats(bar)), full=True, pitches=[], flags=[], pre=pending)]
                    pending, bar = [], bar + 1
                continue
            if dur:
                length = F(4, int(dur.rstrip("."))) * (F(3, 2) if dur.endswith(".") else 1)
            flags = FLAG.findall(tail)
            assert "".join(flags) == tail, token
            names = [] if head == "r" else head.strip("<>").split()
            bars.setdefault(bar, []).append(dict(at=position, dur=length, full=False, flags=flags,
                                                 pitches=[pitch(n) for n in names], pre=pending))
            pending, position = [], position + length
            assert position <= beats(bar), f"bar {bar} too long"
            if position == beats(bar):
                bar, position = bar + 1, F(0)
    assert (bar, position) == (BARS + 1, 0), f"ended at {bar}+{position}"
    held = []
    for number in range(1, BARS + 1):
        for event in bars[number]:
            event["stop"] = [p for p in held if p in event["pitches"]]
            assert len(event["stop"]) == len(held), f"bar {number}: tie to nowhere"
            event["start"] = event["pitches"] if "~" in event["flags"] else []
            held = event["start"]
    # A tie from a chord into a smaller or changed chord joins only common notes.
    return bars


def direction(body, staff, placement="below", sound=""):
    return (f'<direction placement="{placement}"><direction-type>{body}</direction-type>'
            f'<staff>{staff}</staff>{sound}</direction>')


def wedge(kind, staff):
    return direction(f'<wedge type="{kind}"/>', staff)


CLEFS = dict(treble=("G", 2), alto=("C", 3), bass=("F", 4))


def clef_xml(kind, staff=None):
    sign, line = CLEFS[kind]
    number = f' number="{staff}"' if staff else ""
    return f"<clef{number}><sign>{sign}</sign><line>{line}</line></clef>"


def staff_xml(events, staff, voice, two):
    out = []
    for event in events:
        flags = event["flags"]
        for item in event["pre"]:
            if item in CLEFS:
                out.append(f"<attributes>{clef_xml(item, staff if two else None)}</attributes>")
            elif item == "va":
                out.append(direction('<octave-shift type="down" size="8"/>', staff, "above"))
            elif item == "loco":
                out.append(direction('<octave-shift type="stop" size="8"/>', staff, "above"))
            else:
                raise ValueError(item)
        for flag in flags:
            if flag.startswith("@"):
                out.append(direction(f'<words font-style="italic">{flag[1:].replace("_", " ")}</words>', staff,
                                     "below" if two else "above"))
            elif re.fullmatch(r"\\[mpf]+", flag):
                out.append(direction(f"<dynamics><{flag[1:]}/></dynamics>", staff))
        for sign, kind in ((r"\<", "crescendo"), (r"\>", "diminuendo")):
            if sign in flags:
                out.append(wedge(kind, staff))
        duration = f"<duration>{int(event['dur'] * DIV)}</duration><voice>{voice}</voice>"
        base, dot = event["dur"], ""
        if base not in TYPES and not event["full"]:
            base, dot = base * F(2, 3), "<dot/>"
        kind = "" if event["full"] else f"<type>{TYPES[base]}</type>{dot}"
        fermata = '<fermata type="upright"/>' if r"\fermata" in flags else ""
        if not event["pitches"]:
            out.append(f'<note><rest{" measure=" + chr(34) + "yes" + chr(34) if event["full"] else ""}/>'
                       f"{duration}{kind}<staff>{staff}</staff></note>")
        for i, p in enumerate(event["pitches"]):
            ties = [t for t, group in (("stop", event["stop"]), ("start", event["start"])) if p in group]
            marks = "".join(f'<tied type="{t}"/>' for t in ties)
            if r"\arp" in flags:
                arp = "<arpeggiate/>"
            else:
                arp = ""
            if i == 0:
                marks += '<slur type="stop"/>' * flags.count(")") + '<slur type="start"/>' * flags.count("(")
                if r"\trem" in flags:
                    marks += '<ornaments><tremolo type="single">3</tremolo></ornaments>'
                art = "".join(x for f, x in (("->", "<accent/>"), ("--", "<tenuto/>"), ("-.", "<staccato/>")) if f in flags)
                marks += (f"<articulations>{art}</articulations>" if art else "") + fermata
            marks += arp
            alter = f"<alter>{p[1]}</alter>" if p[1] else ""
            out.append(f'<note>{"<chord/>" if i else ""}<pitch><step>{p[0]}</step>{alter}<octave>{p[2]}</octave></pitch>'
                       + f"{duration.replace('<voice>', ''.join(f'<tie type={chr(34)}{t}{chr(34)}/>' for t in ties) + '<voice>', 1)}"
                       + f"{kind}<staff>{staff}</staff>" + (f"<notations>{marks}</notations>" if marks else "") + "</note>")
        if r"\!" in flags:
            out.append(wedge("stop", staff))
    return "".join(out)


PARTS = {
    "Violin": dict(short="Vln.", sound="strings.violin", program=41, clefs=["treble"], staves=[music.VIOLIN]),
    "Viola": dict(short="Vla.", sound="strings.viola", program=42, clefs=["alto"], staves=[music.VIOLA]),
    "Piano": dict(short="Pno.", sound="keyboard.piano.grand", program=1, clefs=["treble", "bass"],
                  staves=[music.RIGHT, music.LEFT]),
}


def score_xml(names, parsed, breaks=(), pages=(), staff_mm=5.8):
    listing = "".join(
        f'<score-part id="P{i}"><part-name>{n}</part-name><part-abbreviation>{PARTS[n]["short"]}</part-abbreviation>'
        f'<score-instrument id="P{i}-I1"><instrument-name>{n}</instrument-name>'
        f'<instrument-sound>{PARTS[n]["sound"]}</instrument-sound></score-instrument>'
        f'<midi-instrument id="P{i}-I1"><midi-channel>{i}</midi-channel><midi-program>{PARTS[n]["program"]}</midi-program>'
        f"</midi-instrument></score-part>" for i, n in enumerate(names, 1))
    body = []
    for i, name in enumerate(names, 1):
        spec, bars = PARTS[name], []
        two = len(spec["staves"]) == 2
        for bar in range(1, BARS + 1):
            x = [f'<measure number="{bar}">']
            if i == 1 and bar in pages:
                x.append('<print new-page="yes"/>')
            elif i == 1 and bar in breaks:
                x.append('<print new-system="yes"/>')
            if bar in (1, 8):
                x.append("<attributes>" + (f"<divisions>{DIV}</divisions><key><fifths>2</fifths></key>" if bar == 1 else "")
                         + f"<time><beats>{beats(bar)}</beats><beat-type>4</beat-type></time>")
                if bar == 1:
                    x.append(f"<staves>{len(spec['staves'])}</staves>"
                             + "".join(clef_xml(c, s if two else None) for s, c in enumerate(spec["clefs"], 1)))
                x.append("</attributes>")
            if len(names) == 1 and bar in RESTS[name]:
                x.append(f"<attributes><measure-style><multiple-rest>{RESTS[name][bar]}</multiple-rest></measure-style></attributes>")
            if i == 1 and bar in MARKS:
                x.append(direction(f'<rehearsal enclosure="square">{MARKS[bar]}</rehearsal>', 1, "above"))
            if i == 1 and bar in TEMPI:
                words, bpm = TEMPI[bar]
                if bar == 1:
                    x.append(direction(f'<words font-weight="bold">{words}  </words></direction-type><direction-type>'
                                       f"<metronome><beat-unit>quarter</beat-unit><per-minute>{bpm}</per-minute></metronome>",
                                       1, "above", f'<sound tempo="{bpm}"/>'))
                else:
                    x.append(direction(f'<words font-weight="bold">{words}</words>', 1, "above", f'<sound tempo="{bpm}"/>'))
            for s in range(1, len(spec["staves"]) + 1):
                if s == 2:
                    x.append(f"<backup><duration>{beats(bar) * DIV}</duration></backup>")
                x.append(staff_xml(parsed[name][s - 1][bar], s, 1 if s == 1 else 5, two))
            if bar == BARS or bar + 1 in MARKS:
                x.append(f'<barline location="right"><bar-style>{"light-heavy" if bar == BARS else "light-light"}</bar-style></barline>')
            bars.append("".join(x) + "</measure>")
        body.append(f'<part id="P{i}">{"".join(bars)}</part>')
    subtitle = "" if len(names) > 1 else f" – {names[0]}"
    tenths = lambda mm: round(mm / staff_mm * 40, 2)
    margins = "".join(f"<{k}-margin>{tenths(v)}</{k}-margin>" for k, v in (("left", 13), ("right", 13), ("top", 12), ("bottom", 13)))
    return ('<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE score-partwise PUBLIC "-//Recordare//DTD MusicXML 4.0 Partwise//EN" '
            '"http://www.musicxml.org/dtds/partwise.dtd"><score-partwise version="4.0">'
            f"<work><work-title>Tooi Sora He{escape(subtitle)}</work-title></work><identification>"
            '<creator type="composer">Bruno Wen Li\narr. for violin, viola and piano\nafter the transcription by aks</creator></identification>'
            f"<defaults><scaling><millimeters>{staff_mm}</millimeters><tenths>40</tenths></scaling><page-layout>"
            f"<page-height>{tenths(297)}</page-height><page-width>{tenths(210)}</page-width>"
            f'<page-margins type="both">{margins}</page-margins></page-layout></defaults>'
            f"<part-list>{listing}</part-list>{''.join(body)}</score-partwise>")


def add_audio(path):
    """Muse Strings solo violin and viola, Muse Keys grand piano."""
    preset = json.loads((ROOT / "scripts/common/quartet.json").read_text())
    violin, _, viola, _, piano = preset["tracks"]
    piano["instrumentId"] = "grand-piano"
    piano["out"]["volumeDb"] = -3
    for number, track in enumerate((violin, viola, piano), 1):
        track["partId"] = str(number)
    preset["tracks"] = [violin, viola, piano]
    pending = path.with_suffix(".pending")
    with ZipFile(path) as source, ZipFile(pending, "w") as target:
        for entry in source.infolist():
            if entry.filename != "audiosettings.json":
                target.writestr(entry, source.read(entry))
        target.writestr("audiosettings.json", json.dumps(preset, indent=2))
    pending.replace(path)


def engrave(stem, xml):
    source, native, work = OUT / f"{stem}.musicxml", OUT / f"{stem}.mscz", OUT / "musescore" / stem
    source.write_text(xml)
    execute(["-o", str(native), str(source)], work)
    targets = [".pdf"]
    if stem == NAME:
        add_audio(native)
        targets.append(".mid")
    for suffix in targets:
        execute(["-o", str(native.with_suffix(suffix)), str(native)], work)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    parsed = {n: [parse(s) for s in spec["staves"]] for n, spec in PARTS.items()}
    for name, (low, high) in RANGES.items():
        for bar, events in parsed[name][0].items():
            for p in (p for e in events for p in e["pitches"]):
                assert low <= midi(p) <= high, f"{name} bar {bar}: {p} out of range"
    jobs = {NAME: score_xml(list(PARTS), parsed, pages=music.SCORE_PAGES, breaks=music.SCORE_BREAKS)}
    for name in ("Violin", "Viola"):
        jobs[f"tooi-sora-he-{name.lower()}"] = score_xml(
            [name], parsed, pages=music.PART_PAGES[name], breaks=music.PART_BREAKS[name], staff_mm=6.6)
    with ThreadPoolExecutor(len(jobs)) as pool:
        list(pool.map(lambda job: engrave(*job), jobs.items()))


if __name__ == "__main__":
    main()
