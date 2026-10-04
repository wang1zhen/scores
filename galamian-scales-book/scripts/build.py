#!/usr/bin/env python3
"""Isolated snippet/chapter/book builds, independent of personal latexmk config."""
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


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=["snippet", "chapter", "book"])
    parser.add_argument("--source", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    try:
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
            driver.write_text('\\documentclass[en,simple,black,normal,onecol,hang,11pt]{elegantbook}\n\\input{lytex/shared/three-octave-layout.tex}\n\\begin{document}\n\\input{' + source.relative_to(BOOK).as_posix() + '}\n\\end{document}\n')
            source = driver
        probe = shlex.join([sys.executable, str(BOOK / "scripts/inspect_layout.py")])
        output = command(["lilypond-book", "--pdf", "--latex-program=" + probe, "--output=" + str(out), str(source)], BOOK, env, out / "lilypond-book.log")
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
        command(["latexmk", "-norc", "-g", *bibliography_flags, "-lualatex", "-interaction=nonstopmode", "-halt-on-error", str(tex)], out, latex_env, out / "latexmk.log")
        print(tex.with_suffix(".pdf"))
        return 0
    except (OSError, ValueError, RuntimeError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
