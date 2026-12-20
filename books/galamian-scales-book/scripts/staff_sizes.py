"""One engraving scale for the book, previews and portable LilyPond scores."""

from __future__ import annotations

import re
from pathlib import Path

STANDARD = 20
PATTERN = 18
STAFF_SIZES = {"standard": STANDARD, "compact": STANDARD, "pattern": PATTERN}


def pattern_layout(layout):
    """Set the size inside the example's own layout, leaving later scores alone."""
    return layout.replace(r"\layout {", rf"\layout {{ #(layout-set-staff-size {PATTERN})", 1)


# Resolve named sizes before lilypond-book hashes the snippets. Full-width
# examples inherit the geometry probe's text width, including the binding.
EXAMPLE = re.compile(r"\\lilypondfile\[([^]]*)\]\{([^}]+)\}")


def resolve_sizes(text: str, path: Path, sizes: dict[str, int]) -> str:
    def resolve(match):
        options, source = match.groups()
        role = re.search(r"\bstaffsize=([^,\s]+)", options)
        if not role or role[1] not in STAFF_SIZES:
            raise ValueError(f"Expected a named staff size for {source} in {path}")
        size = STAFF_SIZES[role[1]]
        if sizes.setdefault(source, size) != size:
            raise ValueError(f"Conflicting staff sizes for {source} in {path}")
        return match[0].replace(role[0], f"staffsize={size}")

    result, count = EXAMPLE.subn(resolve, text)
    if count != text.count(r"\lilypondfile"):
        raise ValueError(f"Missing staff size or malformed example in {path}")
    return result


def prepare_examples(book: Path, stage: Path | None = None) -> dict[str, int]:
    """Validate all named sizes and optionally stage the resolved chapters."""
    sizes = {}
    for path in (book / "lytex").glob("0*/*.lytex"):
        text = resolve_sizes(path.read_text(), path, sizes)
        if stage is not None:
            target = stage / path.relative_to(book)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(text)
    return sizes
