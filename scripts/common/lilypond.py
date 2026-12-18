#!/usr/bin/env python3
"""Conversion, validation and engraving with LilyPond and python-ly."""
from __future__ import annotations

import contextlib
import hashlib
import io
import json
from pathlib import Path
import re
import subprocess
import sys
import xml.etree.ElementTree as ET

from . import musicxml as mx


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def write_json(path: Path, data) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")


def run(command: list[str], log: Path, *, cwd: Path | None = None) -> str:
    log.parent.mkdir(parents=True, exist_ok=True)
    try:
        result = subprocess.run(command, cwd=cwd, capture_output=True, text=True)
    except FileNotFoundError as error:
        raise mx.MusicError(f"Missing tool {command[0]}") from error
    output = result.stdout + result.stderr
    log.write_text(output)
    if result.returncode:
        raise mx.MusicError(f"{command[0]} failed ({result.returncode}); see {log}\n{output[-2000:]}")
    return output


def tool_versions() -> dict:
    from importlib.metadata import version
    return {"python": sys.version.split()[0], "python-ly": version("python-ly"),
            "lilypond": subprocess.check_output(["lilypond", "--version"], text=True).splitlines()[0]}


def convert(source: Path, destination: Path) -> str:
    if destination.suffix != ".ly" or source.resolve() == destination.resolve():
        raise mx.MusicError("Conversion output must be a separate .ly file")
    if destination.exists():
        raise mx.MusicError(f"Conversion output already exists: {destination}; choose a new path")
    destination.parent.mkdir(parents=True, exist_ok=True)
    log = destination.with_suffix(".import.log")
    command = ["musicxml2ly", "--absolute", "--no-page-layout", "--no-stem-directions",
               "--no-rest-positions"]
    # 2.26 adds font-size tweaks that python-ly cannot export. 2.24 lacks this flag.
    if "--dynamics-scale" in run(["musicxml2ly", "--help"], log):
        command.append("--dynamics-scale=0")
    output = run([*command, "--output=" + str(destination), str(source.resolve())], log)
    write_json(destination.with_suffix(".import.json"), {
        "source": str(source.resolve()), "sha256": digest(source), "tools": tool_versions(),
        "warnings": [line for line in output.splitlines() if "warning:" in line.lower()]})
    return destination.read_text()


def assignment_body(text: str, name: str) -> str:
    """Use LilyPond lexical tokens, so braces in strings/comments do not delimit music."""
    import ly.document
    from ly.lex.lilypond import OpenBracket, CloseBracket
    match = re.search(r"(?m)^" + re.escape(name) + r"\s*=", text)
    if not match:
        raise mx.MusicError(f"Cannot find music variable {name}")
    doc = ly.document.Document(text)
    source = ly.document.Source(ly.document.Cursor(doc), True, tokens_with_position=True)
    depth, begin = 0, None
    for token in source:
        if token.pos < match.end():
            continue
        if isinstance(token, OpenBracket):
            if begin is None:
                begin = token.end
            depth += 1
        elif isinstance(token, CloseBracket) and begin is not None:
            depth -= 1
            if depth == 0:
                return text[begin:token.pos].strip()
    raise mx.MusicError(f"Unclosed music variable {name}")


def converted_measures(body: str, count: int) -> list[str]:
    # Preserve numeric tempo as music, not musicxml2ly 2.26's display-only markup.
    body = re.sub(r"\\tweak\s+direction\s+#UP\s+\\tempo\s+\\markup\s+"
                  r"\\normal-text\s+\\concat\s+\{\s*"
                  r'(?:\\fontsize\s+#[\d.-]+\s+\\bold\s+"[^"]*"\s+)?'
                  r"\\normal-text\s+\\smaller\s+\{\s*"
                  r"\\fontsize\s+#-2\s+\\rhythm\s+\{\s*(\d+\.?)\s*\}\s*"
                  r"\\char\s+##x2009\s*=\s*\\char\s+##x2009\s+(\d+)\s*\}\s*\}",
                  r"\\tempo \1 = \2", body)
    # A double bar replaces the usual bar check before the measure label.
    body = re.sub(r'(\\bar\s+"\|\|")\s*%\s*(\d+)', r'\1 | % \2', body)
    # 2.24 can use a check as the bar label. 2.26 can add one after a labelled bar.
    body = re.sub(r"\|\s*\\barNumberCheck\s+#(\d+)", r"| % \1\n", body)
    body = re.sub(r"\\barNumberCheck\s+#\d+", "", body)
    # 2.24 merges consecutive full-bar rests; restore individual bar boundaries.
    def expand_rests(match):
        rest, repeats, following = match.groups()
        return "\n".join(f"{rest} | % {number}" for number in
                         range(int(following) - int(repeats) + 1, int(following) + 1))
    body = re.sub(r"\b(R\d+\.*)\*(\d+)\s*\|\s*%\s*(\d+)", expand_rests, body)
    result, begin = [], 0
    # 2.24 omits the measure number after an explicit double bar.
    boundary = r'\|\s*%\s*(\d+)\s*\n|(?<=\\bar "\|\|")[ \t]*\n'
    for match in re.finditer(boundary, body):
        if match[1] and int(match[1]) != len(result) + 1:
            raise mx.MusicError("Converter measure labels are not sequential; inspect the import log")
        result.append(body[begin:match.start()].strip() + " |")
        begin = match.end()
    tail = body[begin:].strip()
    if tail:
        rest = re.fullmatch(r'(R\d+\.*)\*(\d+)(\s*\\bar\s+"[^"]+")?', tail)
        if rest:
            result.extend([rest[1] + " |"] * int(rest[2]))
            if rest[3]:
                result[-1] = rest[1] + rest[3]
        else:
            result.append(tail)
    if len(result) == count + 1:
        import ly.document
        import ly.music
        from ly.music.items import MusicList
        # 2.24 may label the first bar before its notes, after initial context.
        prefix = result[0].removesuffix(" |").strip()
        tree = ly.music.document(ly.document.Document("{ " + prefix + " }"))
        expressions = [node for node in tree if isinstance(node, MusicList)]
        if len(expressions) == 1 and expressions[0].length() == 0:
            result[1] = prefix + "\n" + result[1]
            result = result[1:]
    if len(result) != count:
        raise mx.MusicError(f"Converted measure count {len(result)} != source count {count}")
    return result


def managed_text(variable: str, bars: list[str], *, chords: bool = False) -> str:
    body = "\n".join(f"  % @measure {index}\n  {music}" for index, music in enumerate(bars, 1))
    return '\\version "2.24.4"\n\n' + variable + " = " + ("\\chordmode " if chords else "") + "{\n" + body + "\n}\n"


def export_xml(text: str, destination: Path) -> ET.Element:
    import ly.document
    import ly.music
    from ly.music.items import Chord, Note
    import ly.musicxml
    tree = ly.music.document(ly.document.Document(text))
    if any(isinstance(n, Chord) and sum(isinstance(c, Note) for c in n) > 1 for n in tree.descendants()):
        raise mx.MusicError("python-ly 0.9.10 can misplace double stops across measures; edit this phrase directly in LilyPond")
    if re.search(r"\\(?:tuplet|times)\b", text):
        raise mx.MusicError("python-ly 0.9.10 can misplace tuplets across measures; edit this phrase directly in LilyPond")
    messages = io.StringIO()
    try:
        with contextlib.redirect_stdout(messages), contextlib.redirect_stderr(messages):
            writer = ly.musicxml.writer()
            writer.parse_text(text)
            xml = writer.musicxml()
    except Exception as error:
        raise mx.MusicError(f"python-ly cannot export this phrase: {error}") from error
    destination.with_suffix(".export.log").write_text(messages.getvalue())
    if messages.getvalue().strip():
        raise mx.MusicError(f"Unsupported export constructs; see {destination.with_suffix('.export.log')}")
    xml.write(str(destination))
    root = mx.load(destination)
    if len(root.findall("part")) != 1:
        raise mx.MusicError("Excerpt must contain exactly one part")
    errors = mx.validate(mx.measures(root.find("part")))
    if errors:
        raise mx.MusicError("; ".join(errors))
    return root


def compile_ly(source: Path, out: Path) -> None:
    out.parent.mkdir(parents=True, exist_ok=True)
    output = run(["lilypond", "-I", str(source.parent), "--output=" + str(out), str(source.resolve())], out.with_suffix(".build.log"))
    bad = [x for x in output.splitlines() if "barcheck failed" in x.lower() or "unterminated" in x.lower()]
    if bad:
        raise mx.MusicError("; ".join(bad))
