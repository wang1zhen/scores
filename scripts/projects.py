"""Locate projects independently of the caller's working directory."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"
DEFAULT = ROOT / "arrangements/haruhikage"


def resolve_project(value: str) -> Path:
    path = Path(value)
    if path.is_absolute() or "/" in value:
        return path.resolve()
    if not path.name or path.name == "..":
        raise ValueError("Specify a project name or a project directory")
    matches = [ROOT / group / path for group in ("arrangements", "studies", "books")
               if (ROOT / group / path).is_dir()]
    if len(matches) != 1:
        raise ValueError(f"Unknown or ambiguous project: {value}")
    return matches[0]
