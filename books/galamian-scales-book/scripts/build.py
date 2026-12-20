#!/usr/bin/env python3
"""Build snippets, chapters, the complete book and individual volumes."""
from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import subprocess
import sys

BOOK = Path(__file__).resolve().parents[1]


def command(args, cwd, env, log):
    result = subprocess.run(args, cwd=cwd, env=env, capture_output=True, text=True)
    log.write_text(result.stdout + result.stderr)
    if result.returncode:
        raise RuntimeError(f"{' '.join(args)} failed; see {log}\n{(result.stdout + result.stderr)[-2500:]}")
    return result.stdout + result.stderr


# Resolve named sizes before lilypond-book hashes the snippets. Full-width
# examples inherit the geometry probe's text width, including the binding.
STAFF_SIZES = {"standard": 15, "compact": 14, "pattern": 13}


def prepare_chapters(out: Path) -> Path:
    stage = out / "inputs"
    for path in (BOOK / "lytex").glob("0[123]*/*.lytex"):
        target = stage / path.relative_to(BOOK)
        target.parent.mkdir(parents=True, exist_ok=True)
        text = path.read_text()
        for role, size in STAFF_SIZES.items():
            text = text.replace(f"staffsize={role}", f"staffsize={size}")
        if re.search(r"staffsize=[a-z]", text):
            raise ValueError(f"Unknown staff size in {path}")
        target.write_text(text)
    return stage


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=["snippet", "chapter", "book"])
    parser.add_argument("--volumes-only", action="store_true", help="Skip the combined PDF for book builds")
    parser.add_argument("--source", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    try:
        if args.volumes_only and args.target != "book":
            parser.error("--volumes-only requires the book target")
        if args.target != "book" and not args.source:
            parser.error("--source is required for snippets and chapters")
        source = (BOOK / "galamian-scales.lytex") if args.target == "book" else args.source.resolve()
        source.relative_to(BOOK)
        if not source.is_file():
            parser.error("Source file does not exist")
        relative = source.relative_to(BOOK).with_suffix("") if args.target != "book" else Path()
        out = (args.output or BOOK / "build" / args.target / relative).resolve()
        out.mkdir(parents=True, exist_ok=True)
        env = os.environ.copy()
        cache = BOOK / "build" / "cache"
        for name in ["tex-var", "tex-cache", "temp"]:
            (cache / name).mkdir(parents=True, exist_ok=True)
        env.update(TEXMFVAR=str(cache / "tex-var"), TEXMFCACHE=str(cache / "tex-cache"),
                   TEXMFOUTPUT=str(cache), TMPDIR=str(cache / "temp"),
                   TEXINPUTS="." + os.pathsep + str(BOOK) + os.pathsep)
        versions = {}
        for tool in ["lilypond", "lilypond-book", "lualatex", "latexmk"]:
            result = subprocess.run([tool, "--version"], capture_output=True, text=True)
            versions[tool] = result.stdout.splitlines()[:2]
        (out / "tools.json").write_text(json.dumps(versions, indent=2) + "\n")
        if args.target == "snippet":
            command(["lilypond", "-I", str(BOOK), "--output=" + str(out / source.stem), str(source)], BOOK, env, out / "lilypond.log")
            print(out / (source.stem + ".pdf"))
            return 0
        if args.target == "chapter":
            driver = out / "chapter.lytex"
            part = source.parent.name.partition("-")[2].title()
            chapter = int(source.name[:2]) if source.name[:2].isdigit() else 1
            driver.write_text(
                r"\documentclass[en,simple,black,normal,onecol,hang,11pt]{elegantbook}" "\n"
                r"\input{lytex/shared/book-layout.tex}" "\n"
                r"\begin{document}" "\n"
                rf"\renewcommand{{\InstrumentName}}{{{part}}}" "\n"
                rf"\setcounter{{chapter}}{{{chapter - 1}}}" "\n"
                rf"\input{{{source.relative_to(BOOK).as_posix()}}}" "\n"
                r"\end{document}" "\n")
            source = driver
        probe = shlex.join([sys.executable, str(BOOK / "scripts/inspect_layout.py")])
        stage = prepare_chapters(out)
        args_book = ["lilypond-book", "--pdf", "-I", str(stage), "-I", str(BOOK),
                     "--latex-program=" + probe, "--output=" + str(out)]
        if args.target == "book":
            jobs = min(6, os.cpu_count() or 1)
            args_book.append(f"--process=lilypond --formats=ps -djob-count={jobs}")
        output = command([*args_book, str(source)], stage, env, out / "lilypond-book.log")
        if "Unable to auto-detect default settings" in output:
            raise RuntimeError(f"LuaLaTeX page detection failed; inspect {out / 'lilypond-book.log'} and the local font cache before publishing")
        tex = out / (source.stem + ".tex")
        # latexmk resets TEXMFOUTPUT to its aux directory. Relative font-cache
        # paths stay writable under LuaTeX's output restrictions in that cwd.
        for name in ["tex-var", "tex-cache"]:
            local = out / "cache" / name
            if not local.exists():
                shutil.copytree(cache / name, local)
        latex_env = env.copy()
        latex_env.update(TEXMFVAR="cache/tex-var", TEXMFCACHE="cache/tex-cache")
        authored = [BOOK / "galamian-scales.lytex", *list((BOOK / "lytex").rglob("*.lytex")),
                    *list((BOOK / "lytex").rglob("*.tex"))]
        bibliography = any(re.search(r"\\(?:\w*cite\w*|addbibresource|bibliography|printbibliography)\b",
                                     re.sub(r"%[^\n]*", "", p.read_text())) for p in authored)
        bibliography_flags = [] if bibliography else ["-bibtex-"]
        # One engraving pass supplies the same systems to all four PDFs.
        # Each driver has its own .aux, contents, bookmarks and page numbers.
        drivers = [] if args.volumes_only else [tex]
        if args.target == "book":
            for instrument in ("Violin", "Viola", "Cello"):
                driver = out / f"{tex.stem}-{instrument.lower()}.tex"
                driver.write_text(rf"\def\GalamianVolume{{{instrument}}}" "\n"
                                  rf"\input{{{tex.name}}}" "\n")
                drivers.append(driver)
        for driver in drivers:
            log = "latexmk.log" if driver == tex else f"{driver.stem}.latexmk.log"
            command(["latexmk", "-norc", "-g", *bibliography_flags, "-lualatex",
                     "-interaction=nonstopmode", "-halt-on-error", str(driver)],
                    out, latex_env, out / log)
            print(driver.with_suffix(".pdf"), flush=True)
        return 0
    except (OSError, ValueError, RuntimeError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
