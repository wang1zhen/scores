"""Write ly/, viola.ly, violin.ly and book.json from the rules of the seven finger patterns.

Seven patterns x three string pairs x seven positions. Everything stays in one position
and uses natural notes only, so a string, a position and a finger decide each note.
The violin edition follows the same rules on the strings a fifth higher, also in natural notes.
"""
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
ROMAN = ("I", "II", "III", "IV", "V", "VI", "VII")
# Fingers on the lower string, on the upper string, and those printed in measure A.
# The first finger of each pair is the anchor. In VII, fingered octaves, the hand opens:
# fingers 3 and 4 stop the notes a step above their usual places (STRETCH).
PATTERNS = [((1, 3), (2, 4), "12"), ((1, 2), (3, 4), "13"), ((2, 3), (1, 4), "12"), ((3, 4), (1, 2), "13"),
            ((1, 4), (2, 3), "12"), ((2, 4), (1, 3), "12"), ((1, 2), (3, 4), "1234")]
STRETCH = (0, 0, 0, 0, 0, 0, 1)
OPEN = {"C": -7, "G": -3, "D": 1, "A": 5, "E": 9}  # open strings in staff steps from middle C
PAIRS = {"viola": ("GD", "CG", "DA"), "violin": ("DA", "GD", "AE")}  # printed order
PLACES = ("1st", "2nd", "3rd", "4th", "5th", "6th", "7th")
TREBLE = 12  # viola: treble clef from the position whose top note reaches a''


def name(step):
    octave = step // 7 + 1
    return "cdefgab"[step % 7] + ("'" * octave if octave > 0 else "," * -octave)


def mark(text):
    return rf'\mark \markup \small \bold "{text}" '


def eighths(notes, slur=None, first=""):
    """Eight eighths; slur "^" or "_" joins them by fours on that side."""
    out = []
    for i, note in enumerate(notes):
        out.append(note + ("8" if i == 0 else "") + (first if i == 0 else "")
                   + (f"{slur}(" if slur and i % 4 == 0 else ")" if slur and i % 4 == 3 else ""))
    return " ".join(out)


def position(pattern, pair, number, clef):
    """Six systems as (upper, lower) bars; MuseScore gets eight, a page to a position.

    Bar lines follow their bar; clef is None if unchanged."""
    low, high, shown = PATTERNS[pattern]
    a, b = (name(OPEN[pair[0]] + f + number) for f in low)
    c, d = (name(OPEN[pair[1]] + f + STRETCH[pattern] + number) for f in high)
    finger = lambda f, side: f"{side}{f}" if str(f) in shown else ""
    both, end = r'\bar ":..:"', r'\bar ":|."'
    vib = r'^\markup \italic "vib."'
    opening = (rf'\clef {clef} ' if clef else "") + mark(f"{PLACES[number]} Position · A")
    bars = [
        (opening + rf"{c}2{finger(high[0], '^')}\downbow {d}4{finger(high[1], '^')}\upbow( {c})",
         f"{a}4{finger(low[0], '_')}( {b}){finger(low[1], '_')} {b}2", both),
        (mark("B") + f"{c}2 {d}", eighths([a, b] * 4, "_"), both),
        (mark("C") + eighths([c, d] * 4, "^"), f"{a}2 {b}", both + r" \sheetBreak"),
        (mark("D") + f"{c}4( {d}) {c}( {d})", eighths([a, b] * 4), both),
        (mark("E") + eighths([c, d] * 4), f"{a}4( {b}) {a}( {b})", both + r" \break"),
        (mark("F") + eighths([c, d] * 4, "^"), eighths([a, b] * 4, "_"), both),
        (mark("G") + eighths([c, d] * 4, "^"), eighths([b, a] * 4, "_"), both + r" \sheetBreak"),
        (mark("H") + r'\onString "Lift Fingers" ' + eighths([c, d] * 4, "^", r"\startTextSpan"),
         eighths([a, b] * 4, "_"), both),
        (mark("I") + eighths([c, d] * 4, "^") + r"\stopTextSpan", eighths([b, a] * 4, "_"), end),
        (rf"{c}2\downbow{vib} {d}\upbow{vib}", f"{a}2 {b}", "|"),
        (f"{c}1{vib}", f"{a}1", r'\bar "||" \break \bar ".|:"'),
    ]

    def single(notes, marks, line):
        line_up = [n + ("8" if i == 0 else "") + marks.get(i, "") for i, n in enumerate(notes)]
        bars.append((r"\oneVoice \stemDown " + " ".join(line_up), "s1", line))

    wave = [a, b, c, d, d, c, b, a]
    # Pattern I spells out the second bow stroke; the others print the first one only.
    for bow, other in ((r"\downbow", r"\upbow"), (r"\upbow", r"\downbow")):
        single(wave, {0: bow, **({1: other} if pattern == 0 else {})}, "|")
        single(wave, {6: '^"*"^(', 7: ")"}, both + (r" \break" if bow == r"\upbow" else ""))
    for notes, line in (([a, b, c, d, c, b] * 2, both), ([d, c, b, a, b, c] * 2, both + r" \break")):
        music = " ".join(n + (r"8\downbow" if i == 0 else "") for i, n in enumerate(notes))
        bars.append((r"\oneVoice \stemDown \tuplet 3/2 4 { " + music + " }", "s1", line))
    for index, (group, sign) in enumerate((([a, c, b, d], "†"), ([c, a, d, b], "†"), ([b, c, a, d], "‡"),
                                           ([c, b, d, a], "‡"), ([a, b, c, d], None), ([d, c, b, a], None))):
        single(group * 2, {0: r"\downbow", **({2: f'^"{sign}"'} if sign else {})}, end if index == 5 else both + r" \break" * (index == 3))
    bars.append((rf"\voiceOne {c}1{vib}", f"{a}1", None))
    return bars


def write(instrument, number, comment, bars):
    clef = "alto" if instrument == "viola" else "treble"
    voices = []
    for voice, suffix in enumerate(("", "-lower")):
        lines = [f'"{instrument}-{number}{suffix}" = \\absolute {{',
                 rf"  \clef {clef} \key c \major \numericTimeSignature \time 4/4" if not voice
                 else r"  \key c \major \time 4/4",
                 r"  \voiceOne" if not voice else r"  \voiceTwo"]
        if bars[0][2] == r'\bar ":..:"':
            lines.append(r'  \bar ".|:"')
        lines += [f"  {bar[voice]} {bar[2]} % {i}" for i, bar in enumerate(bars, 1)]
        voices.append("\n".join(lines) + "\n}\n")
    path = HERE / "ly" / instrument / f"{number}.ily"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(f'\\version "2.24.4"\n\n% {comment}\n% Written by generate.py; edit the rules there.\n\n' + "\n".join(voices))


def exercise(instrument, pattern, pair):
    bars, clef = [], "alto" if instrument == "viola" else "treble"
    for number in range(7):
        treble = OPEN[pair[1]] + PATTERNS[pattern][1][1] + STRETCH[pattern] + number >= TREBLE
        changed = "treble" if treble and clef == "alto" else None
        clef = changed or clef
        part = position(pattern, pair, number, changed)
        turn = r"\pageBreak" if number % 2 == 0 else r"\break \sheetPage"
        upper, lower, _ = part[-1]
        part[-1] = (upper, lower, r'\bar "|."' if number == 6 else rf'\bar "||" {turn} \bar ".|:"')
        if number:
            part[0] = (r"\voiceOne " + part[0][0], *part[0][1:])
        bars += part
    return bars


def index(instrument):
    """First-position double stops of every pattern on each pair of strings."""
    bars = []
    for pattern, (low, high, _) in enumerate(PATTERNS):
        for place, pair in enumerate(PAIRS[instrument]):
            a, b = (name(OPEN[pair[0]] + f) for f in low)
            c, d = (name(OPEN[pair[1]] + f + STRETCH[pattern]) for f in high)
            label = f"{ROMAN[pattern]} · {pair[0]} and {pair[1]}" if place == 0 else f"{pair[0]} and {pair[1]}"
            line = "|" if place < 2 else r'\bar "||" \break' if pattern < 6 else r'\bar "|."'
            bars.append((mark(label) + f"{c}2^{high[0]} {d}^{high[1]}", f"{a}2_{low[0]} {b}_{low[1]}", line))
    return bars


def edition(instrument):
    """Write one instrument's music and volume; return its book.json entries."""
    scores, music = {}, []
    for pattern, roman in enumerate(ROMAN):
        for place, pair in enumerate(PAIRS[instrument]):
            number, strings = f"{pattern + 1}{place + 1}", f"{pair[0]} and {pair[1]} Strings"
            write(instrument, number, f"Pattern {roman}, {strings}", exercise(instrument, pattern, pair))
            scores[f"{instrument}-{number}"] = {"title": f"Vamos Pattern {roman} · {strings}",
                                                "file": f"pattern-{pattern + 1}/{place + 1}-{pair.lower()}"}
            keep = sorted({PATTERNS[pattern][0][0], PATTERNS[pattern][1][0]})
            music.append((number, f"Pattern {roman}", f"{strings} · Keep fingers {keep[0]} and {keep[1]} down"))
    write(instrument, "81", "Index of the basic patterns, first position", index(instrument))
    scores[f"{instrument}-81"] = {"title": f"Vamos · Index of Basic Patterns", "file": "index-of-basic-patterns"}
    music.append(("81", "Index of Basic Patterns", "First Position"))

    includes = "\n".join(f'\\include "ly/{instrument}/{n}.ily"' for n, *_ in music)
    body = "\n".join(rf"""
\score {{
  \new Staff << \new Voice \"{instrument}-{n}" \new Voice \"{instrument}-{n}-lower" >>
  \header {{ number = "{title}" movement = "{subtitle}"{' breakbefore = ##t' if i else ''} }}
}}""" for i, (n, title, subtitle) in enumerate(music))
    extra = "" if instrument == "viola" else f'\\include "layout-{instrument}.ily"\n'
    (HERE / f"{instrument}.ly").write_text(rf"""\version "2.24.4"
\include "../shared/solo.ily"
\include "layout.ily"
{extra}
{includes}
{body}
""")
    return scores


def main():
    book = {"build": "vamos", "composer": "Roland Vamos",
            "editors": {"viola": "据样章推导重排", "violin": "据样页推导重排"},
            "scores": {key: entry for instrument in PAIRS for key, entry in edition(instrument).items()}}
    (HERE / "book.json").write_text(json.dumps(book, ensure_ascii=False, indent=1) + "\n")


if __name__ == "__main__":
    main()
