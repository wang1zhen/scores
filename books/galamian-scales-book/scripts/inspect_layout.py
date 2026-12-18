#!/usr/bin/env python3
"""LilyPond's geometry probe needs a page with LuaTeX 1.24.

Only its generated inspection document is changed, never the book source.
All probe outputs remain next to the generated input in build/cache/temp.
"""
from pathlib import Path
import subprocess
import sys

source = Path(sys.argv[-1]).resolve()
text = source.read_text()
if not any(marker in text for marker in (
    r"\typeout{textwidth=\the\textwidth}",
    r"\typeout{paperwidth=\the\paperwidth}",
)):
    raise SystemExit("Expected lilypond-book's generated geometry inspection document")
source.write_text(text.replace(r"\end{document}", r"\null\end{document}"))
result = subprocess.run(["lualatex", "-interaction=nonstopmode", "-halt-on-error",
                         "-output-directory=" + str(source.parent), str(source)])
raise SystemExit(result.returncode)
