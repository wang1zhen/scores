"""Build portable LilyPond and MuseScore editions of the three scale chapters."""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
from xml.etree import ElementTree as ET
from zipfile import ZipFile, ZIP_DEFLATED

from staff_sizes import PATTERN, STANDARD, pattern_layout
from scales import BOOK, LETTERS, MARK, NATURAL, NOTE, pitch_name, read_scale

OUT = BOOK / "build" / "three-octave"
INSTRUMENTS = {"01-violin": 41, "02-viola": 42, "03-cello": 43}


def title(path):
    if path.name.startswith("003"):
        return "Acceleration Exercise"
    name = path.stem[4:].removesuffix("-scale").replace("-flat", "♭").replace("-sharp", "♯")
    return name.replace("duport-", "Duport · ").replace("-", " ").title()


def page_start(index, name):
    # One tonic per page. Keep the upper G with the final trio,
    # and start the two Duport examples together on a separate page.
    return index % 3 == 0 and (index < 36 or name == "Cello")


def fingering_guide(name):
    guide = "First above, second below."
    if name == "Viola":
        guide += " Third underlined below the second."
    return guide + " Parentheses indicate alternate fingers."


def portable_engraving():
    """Embed both the finger markups and their placement in standalone scores."""
    shared = BOOK / "ly/shared"
    fingers = (shared / "fingerings.ily").read_text().split("\n", 1)[1]
    settings = (shared / "three-octave-scales.ily").read_text()
    return fingers + "\n" + settings[settings.index("stemlessScales ="):]


def portable_ly(paths, instrument, out):
    """Inline the book snippets so the result can be opened outside this checkout."""
    shared = BOOK / "ly/shared"
    style = (shared / "three-octave-scale-example.ily").read_text().split(r"\layout", 1)[1]
    # Keep each layout local to its score. The scale layout removes the
    # time signature engraver, which the acceleration exercise needs.
    demo = paths[0].read_text()
    demo_layout, demo_score = demo[demo.index(r"\layout"):].split(r"\score {", 1)
    header = r'''\version "2.24.4"
#(set-global-staff-size STAFF_SIZE)
\header {
  title = "Three-Octave Scales"
  subtitle = "Galamian Scale System   ·   INSTRUMENT"
  tagline = ##f
}
\paper {
  #(set-paper-size "a4")
  indent = 0
  ragged-last = ##f
  left-margin = 10\mm
  right-margin = 10\mm
  top-margin = 9\mm
  bottom-margin = 9\mm
  system-system-spacing.basic-distance = #10
  system-system-spacing.minimum-distance = #7
  system-system-spacing.padding = #1
  score-markup-spacing.basic-distance = #6
  markup-system-spacing.basic-distance = #6
  score-system-spacing.basic-distance = #12
  score-system-spacing.minimum-distance = #8
  score-markup-spacing.padding = #1.5
  score-system-spacing.padding = #2
  markup-system-spacing.padding = #1
  oddHeaderMarkup = \markup \unless \on-first-page \fill-line {
    \smallCaps "INSTRUMENT" \italic "Three-Octave Scales" \fromproperty #'page:page-number-string
  }
  evenHeaderMarkup = \oddHeaderMarkup
}
'''.replace("INSTRUMENT", instrument).replace("STAFF_SIZE", str(STANDARD))
    text = [header, portable_engraving(),
            r'\markup \vspace #1',
            r'\markup \bold "Acceleration Exercise"',
            r'\markup \small "Keep the quarter note steady. Start at 50–60 beats per minute."',
            "\\score {\n" + pattern_layout(demo_layout.strip()) + demo_score, "scaleLayout = \\layout" + style]
    for index, path in enumerate(paths[1:]):
        if page_start(index, instrument):
            text.append(r"\pageBreak")
        if index == 0:
            text.append(r'\markup \small \italic \wordwrap-string "Read four groups of twelve. ' + fingering_guide(instrument) + '"')
            if instrument == "Cello":
                text.append(r'\markup \small \italic \wordwrap-string "In harmonic minor the lower fingering avoids the stretch from degree six to seven."')
        if "040-duport" in path.name:
            text.append(r'\markup \small \italic \wordwrap-string "Duport — System 1 above, System 2 below. The loop with a stem indicates the thumb."')
        music = path.read_text().split(r"\score {", 1)[1]
        text.append(r'\score {' + '\n  \\scaleLayout\n  \\header { piece = \\markup \\italic "' + title(path) + '" }' + music)
    out.write_text("\n".join(text))


TOKEN = re.compile(r"\\clef (?P<clef>\w+)|\\ottava #(?P<shift>\d)|" + NOTE.pattern)


def marking_text(value):
    if value.startswith(r"\markup \fingerRows"):
        second, third = re.findall(r'"([^"]*)"', value)
        third = re.sub(r"\(?[0-4]\)?", r"<u>\g<0></u>", third)
        third = third.replace("</u> <u>", "</u><u>")
        return "\n".join(filter(None, (second, third))).replace("R", "Ⓡ")
    if not value.isdigit():
        lines = []
        for style, item in re.findall(r'(?:\\(\w+) )?"([^"]+)"', value):
            if style == "underline":
                raise ValueError("Use fingerRows below the note for third fingerings")
            if style == "circle":
                item = "Ⓡ"
            elif style == "musicglyph":
                item = "<sym>stringsThumbPosition</sym>"
            lines.append(item)
        value = "\n".join(lines)
    return value


def markings(text):
    music = re.sub(r'%[^\n]*', '', text.split(r'\key ', 1)[1].split('\n', 1)[1])
    clef = shift = None
    for m in TOKEN.finditer(music):
        if m["clef"]:
            clef = m["clef"]
        elif m["shift"]:
            shift = m["shift"]
        else:
            sides = {}
            end = m.end()
            while mark := MARK.match(music, end):
                end = mark.end()
                side = "above" if mark[1] == "^" else "below"
                if side in sides:
                    raise ValueError(f"Repeated {side} fingering near {music[m.start():end]!r}")
                sides[side] = marking_text(mark[2])
            if re.match(r"[\^_](?!\\(?:upbow|downbow|markup \\italic))", music[end:]):
                raise ValueError(f"Unsupported fingering near {music[m.start():end+40]!r}")
            yield clef, shift, sides
            clef = shift = None


def tag(parent, name, value=None, **attrs):
    node = ET.SubElement(parent, name, attrs)
    if value is not None:
        node.text = str(value)
    return node


def score_instrument(part, name):
    # A program number alone can select the six-string baryton for Cello.
    instrument = tag(part, "score-instrument", id="P1-I1")
    tag(instrument, "instrument-name", name)
    tag(instrument, "instrument-sound", "strings." + name.lower())


def musicxml(paths, name, program, output):
    root = ET.Element('score-partwise', version="4.0")
    tag(tag(root, "work"), "work-title", "Three-Octave Scales")
    part = tag(tag(root, "part-list"), "score-part", id="P1")
    tag(part, "part-name", name)
    score_instrument(part, name)
    tag(tag(part, "midi-instrument", id="P1-I1"), "midi-program", program)
    part = tag(root, "part", id="P1")
    all_notes = []
    home = {"Violin": "treble", "Viola": "alto", "Cello": "bass"}[name]
    previous_key = None
    # The demo is the chapter's first scale repeated in different rhythms.
    # Its LilyPond source uses G major plus the instrument's transposition.
    for section, path in enumerate(paths):
        if section == 1:
            demo_end = len(part)
        demo = section == 0
        source = path.read_text()
        key, pitches = read_scale(paths[1].read_text() if demo else source)
        letter, alter = pitch_name(key)
        fifths = [0, 2, 4, -1, 1, 3, 5][letter] + 7 * alter - 3 * ("minor" in path.name)
        marks = list(markings(source))
        # The violin printing begins at eighth notes. The two slower
        # passes are printed only for viola and cello.
        first_row = 2 if demo and name == "Violin" else 0
        if len(marks) != (48 * (7 - first_row) if demo else 48):
            raise ValueError(f"{path}: unexpected note count {len(marks)}")
        for i, (clef, shift, fingers) in enumerate(marks):
            row, pos = divmod(i, 48)
            row += first_row
            count = [2, 3, 4, 6, 8, 12, 24][row] if demo else 12
            group = [2, 3, 4, 3, 8, 6, 24][row] if demo else 0
            if pos % count == 0:
                measure = tag(part, "measure", number=str(len(part)+1))
                if section and not i and page_start(section - 1, name):
                    tag(measure, "print", **{"new-page": "yes"})
                elif (i or section) and (not pos or (pos == 24 and (not demo or row <= 2))):
                    tag(measure, "print", **{"new-system": "yes"})
            final_pass = demo and row == 6 and pos == 0
            if not i or clef or final_pass:
                attr = tag(measure, "attributes")
                if not i and demo:
                    tag(attr, "divisions", 24)
                if not i and fifths != previous_key:
                    key_node = tag(attr, "key")
                    tag(key_node, "fifths", fifths)
                    tag(key_node, "mode", "minor" if "minor" in path.name else "major")
                    previous_key = fifths
                if (demo and (not i or final_pass)) or (section == 1 and not i):
                    time = tag(attr, "time")
                    tag(time, "beats", (3 if final_pass else 2) if demo else 12)
                    tag(time, "beat-type", 4)
                if (not i and demo) or clef:
                    sign, line = {"treble": ("G", 2), "alto": ("C", 3), "bass": ("F", 4)}[clef or home]
                    c = tag(attr, "clef")
                    tag(c, "sign", sign)
                    tag(c, "line", line)
            if not i:
                direction = tag(measure, "direction", placement="above")
                tag(tag(direction, "direction-type"), "words", title(path),
                    **{"font-size": "12", "font-weight": "bold"})
                if demo:
                    tag(direction, "sound", tempo="56")
                ottava = 0
            if demo and name == "Viola" and pos == 0:
                label = "1. Slower tempo warm-up / 2." if not row else f"{row + 2}."
                direction = tag(measure, "direction", placement="above")
                tag(tag(direction, "direction-type"), "words", label)
            if shift is not None:
                ottava = int(shift)
                direction = tag(measure, "direction", placement="above")
                tag(tag(direction, "direction-type"), "octave-shift",
                    type="down" if shift == "1" else "stop", size="8")
            ordinal, alteration = pitches[pos]
            octave, step = divmod(ordinal, 7)
            note = tag(measure, "note")
            pitch = tag(note, "pitch")
            tag(pitch, "step", LETTERS[step].upper())
            if alteration:
                tag(pitch, "alter", alteration)
            tag(pitch, "octave", octave)
            tag(note, "duration", [24, 16, 12, 8, 6, 4, 3][row] if demo else 24)
            tag(note, "type", ["quarter", "quarter", "eighth", "eighth", "16th", "16th", "32nd"][row])
            tuplet = demo and row in (1, 3, 5)
            if tuplet:
                mod = tag(note, "time-modification")
                tag(mod, "actual-notes", group)
                tag(mod, "normal-notes", group * 2 // 3)
            if not demo:
                tag(note, "stem", "none")
            if demo and pos % group in (0, group-1):
                notation = tag(note, "notations")
                which = "start" if pos % group == 0 else "stop"
                # A bow spans the complete measure, even for two tuplets.
                if pos % count in (0, count-1):
                    tag(notation, "slur", type=which, number="1")
                if tuplet:
                    tag(notation, "tuplet", type=which)
                if name == "Viola" and i < 6:
                    tag(tag(notation, "technical"), "up-bow" if i % 2 else "down-bow")
                    if i == 5:
                        direction = tag(measure, "direction", placement="above")
                        tag(tag(direction, "direction-type"), "words", "sim.")
            if pos == 47:
                tag(tag(measure, "barline", location="right"), "bar-style",
                    "light-heavy" if path == paths[-1] else "light-light")
            midi = (octave+1)*12 + NATURAL[step] + alteration
            # MSCX stores the written pitch under an ottava line.
            all_notes.append((midi - 12 * ottava, fingers))
    ET.ElementTree(root).write(output, encoding="utf-8", xml_declaration=True)
    return all_notes, demo_end


def musescore(paths, name, program, dest):
    work = OUT / "work" / name
    work.mkdir(parents=True, exist_ok=True)
    xml = work / (dest.name + ".musicxml")
    notes, demo_end = musicxml(paths, name, program, xml)
    export_mscz(xml, dest, notes, name, pattern_ranges=[(0, demo_end)], scale_demo=True)


def export_mscz(xml, dest, notes, name, *, pattern_ranges, scale_demo=False):
    """Finish a single-staff import and verify the saved score in MuseScore."""
    sys.path.insert(0, str(BOOK.parents[1]))
    from scripts.common.musescore import execute

    work = xml.parent
    raw = xml.with_suffix(".mscz")
    execute(["-o", str(raw), str(xml)], work)
    with ZipFile(raw) as source:
        files = {k: source.read(k) for k in source.namelist()}
    scorefile = next(k for k in files if k.endswith(".mscx"))
    doc = ET.fromstring(files[scorefile])
    instrument = doc.find("./Score/Part/Instrument")
    if instrument.findtext("instrumentId") != "strings." + name.lower():
        raise ValueError(f"{name}: wrong instrument after import")
    staff = doc.find("./Score/Staff")
    measures = staff.findall("Measure")
    for start, end in pattern_ranges:
        for index, factor in ((start, PATTERN / STANDARD), (end, 1)):
            change = tag(measures[index], "StaffTypeChange")
            kind = tag(change, "StaffType", group="pitched")
            tag(kind, "name", "stdNormal")
            tag(kind, "mag", factor)
    chords = staff.findall("./Measure/voice/Chord")
    for idx, (chord, (midi, fingers)) in enumerate(zip(chords, notes, strict=True)):
        note = chord.find("Note")
        if int(note.findtext("pitch")) != midi:
            raise ValueError(f"{name} note {idx+1}: imported {note.findtext('pitch')} vs {midi}")
        for placement, value in fingers.items():
            mark = tag(note, "Fingering")
            tag(mark, "placement", placement)
            # MuseScore collapses blank leading lines. Reserve one line in
            # staff spaces when the third fingering is the only one below.
            if value.startswith("<u>"):
                tag(mark, "minDistance", 2.65)
            elif scale_demo and idx < (240 if name == "Violin" else 336):
                tag(mark, "minDistance", 2.35)
            mark.append(ET.fromstring(f"<text>{value}</text>"))
    # Show the subdivision at the start of each repeated tuplet pattern.
    seen = {}
    for tuplet in staff.findall(".//Tuplet"):
        base = tuplet.findtext("baseNote")
        seen[base] = seen.get(base, 0) + 1
        if scale_demo and seen[base] > 2:
            tag(tuplet, "numberType", 2)
            tag(tuplet, "bracketType", 2)
    for time in staff.findall(".//TimeSig"):
        meter = time.findtext("sigN"), time.findtext("sigD")
        if meter == ("12", "4") or (not scale_demo and meter in [("9", "4"), ("1", "1")]):
            tag(time, "visible", 0)
    subtitle = tag(staff.find("VBox"), "Text")
    tag(subtitle, "style", "subtitle")
    caption = tag(subtitle, "text", "Galamian Scale System   ·   " + name + "\n")
    tag(caption, "font", size="9").tail = fingering_guide(name)
    style = ET.fromstring(files["score_style.mss"])
    # MuseScore stores page dimensions in inches.
    margin = 9 / 25.4
    settings = {
        "pagePrintableWidth": float(style.findtext("Style/pageWidth")) - 2 * margin,
        **{f"page{side}{edge}Margin": margin for side in ("Even", "Odd")
           for edge in ("Left", "Top", "Bottom")},
        "minSystemDistance": 6, "minSystemSpread": 6,
        # One staff space in mm is one quarter of LilyPond’s staff height.
        "spatium": STANDARD * 25.4 / (72.27 * 4),
        "genCourtesyTimesig": 0, "genCourtesyKeysig": 0,
        "showMeasureNumber": 0, "minMeasureWidth": 4, "spacingDensity": 1.3,
        "fingeringFontSize": 9, "fingeringMusicalSymbolSize": 30, "slurMinDistance": 0.8,
    }
    if not scale_demo:
        settings.update(fingeringFontSize=9.5, measureSpacing=1.05)
    for key, value in settings.items():
        prop = style.find("Style/" + key)
        if prop is not None:
            prop.text = str(value)
    files["score_style.mss"] = ET.tostring(style, encoding="utf-8", xml_declaration=True)
    files[scorefile] = ET.tostring(doc, encoding="utf-8", xml_declaration=True)
    with ZipFile(dest.with_suffix(".mscz"), "w", ZIP_DEFLATED) as target:
        for key, data in files.items():
            target.writestr(key, data)
    execute(["-o", str(work / "preview.pdf"), str(dest.with_suffix(".mscz"))], work / "review")
    reopened = work / "reopened.musicxml"
    execute(["-o", str(reopened), str(dest.with_suffix(".mscz"))], work / "verify")
    verify_export(xml, reopened, notes)
    print(name, len(notes), sum(len(f) for _, f in notes), "markings")


def written_notes(path):
    """Track the active clef and octave line in these single-voice scores."""
    clef = None
    ottava = None
    for event in ET.parse(path).iter():
        if event.tag == "clef":
            clef = (event.findtext("sign"), event.findtext("line"))
        elif event.tag == "octave-shift":
            kind = event.get("type")
            if kind != "continue":
                ottava = None if kind == "stop" else (kind, event.get("size", "8"))
        elif event.tag == "note":
            yield event, (clef, ottava)


def verify_export(original, reopened, notes):
    """Verify sounding pitch, notation and fingering sides after reopening."""
    pairs = zip(written_notes(original), written_notes(reopened), notes, strict=True)
    for index, ((a, expected_register), (b, register), (_, fingers)) in enumerate(pairs, 1):
        if register != expected_register:
            raise ValueError(f"{reopened}: note {index}: {register} != {expected_register}")
        for field, default in [("step", ""), ("octave", ""), ("alter", "0")]:
            if a.findtext("pitch/" + field, default) != b.findtext("pitch/" + field, default):
                raise ValueError(f"{reopened}: note {index}: changed {field}")
        if a.find("notehead[@parentheses='yes']") is not None and b.find("notehead[@parentheses='yes']") is None:
            raise ValueError(f"{reopened}: note {index}: missing parentheses")
        for mark in ("slur", "up-bow", "down-bow", "tuplet"):
            if sorted(e.get("type", "") for e in a.iter(mark)) != sorted(
                    e.get("type", "") for e in b.iter(mark)):
                raise ValueError(f"{reopened}: note {index}: changed {mark}")
        # MusicXML flattens MSCX text styling, including underlines.
        expected = [(side, re.sub(r"</?(?:u|sym)>", "", text)) for side, text in fingers.items()]
        actual = [(f.get("placement"), f.text) for f in b.iter("fingering")]
        if sorted(actual) != sorted(expected):
            raise ValueError(f"{reopened}: note {index}: {actual} != {expected}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--instrument", choices=INSTRUMENTS)
    parser.add_argument("--format", choices=["ly", "mscz", "both"], default="both")
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    os.environ.update(TMPDIR=str(OUT / "work"), XDG_CACHE_HOME=str(OUT / "work/cache"))
    (OUT / "work").mkdir(exist_ok=True)
    for folder, program in INSTRUMENTS.items():
        if args.instrument and args.instrument != folder:
            continue
        paths = sorted(p for p in (BOOK / "ly" / folder / "03-three-octave-scales").glob("*.ly")
                       if int(p.name[:3]) >= 3)
        name = folder[3:].title()
        dest = OUT / (folder + "-three-octave")
        if args.format != "mscz":
            portable_ly(paths, name, dest.with_suffix(".ly"))
            with dest.with_suffix(".log").open("w") as log:
                subprocess.run(["lilypond", dest.name + ".ly"], cwd=OUT, stdout=log,
                               stderr=subprocess.STDOUT, check=True)
        if args.format != "ly":
            musescore(paths, name, program, dest)
        print(dest)
    if not args.instrument and args.format == "both":
        with ZipFile(OUT / "Three-Octave-Studies.zip", "w", ZIP_DEFLATED) as bundle:
            for folder in INSTRUMENTS:
                for ext in ("ly", "mscz", "pdf"):
                    filename = f"{folder}-three-octave.{ext}"
                    bundle.write(OUT / filename, filename)


if __name__ == "__main__":
    main()
