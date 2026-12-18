"""Remove only reproducible previews or tool caches, never session directories."""
import argparse
import shutil
from pathlib import Path

from .projects import ROOT, BUILD, DEFAULT, resolve_project


def targets(project: Path, caches: bool):
    if caches:
        yield BUILD / "cache"
        yield ROOT / "books/galamian-scales-book/build/cache"
        return
    if project.parent != ROOT / "arrangements" or not (project / "project.json").is_file():
        raise ValueError("Select a configured arrangement to clean its previews")
    for target in ("score", "parts", "midi"):
        directory = BUILD / project.name / target
        yield directory / "tools.json"
        names = ("violin1", "violin2", "viola", "cello") if target == "parts" else ("quartet",)
        for name in names:
            for suffix in (".ly", ".build.log", ".pdf", ".midi"):
                yield directory / (name + suffix)


def clean(project: Path, caches: bool, dry_run: bool):
    paths = list(targets(project, caches))
    for path in paths:
        if path.resolve() != path or path.is_symlink():
            raise ValueError(f"Refusing to clean through a symlink: {path}")
    for path in paths:
        if not path.exists():
            continue
        print(path)
        if not dry_run:
            if caches:
                shutil.rmtree(path)
            elif path.is_file():
                path.unlink()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=["clean", "clean-cache"])
    parser.add_argument("--project", default=DEFAULT, type=resolve_project)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    try:
        clean(args.project, args.command == "clean-cache", args.dry_run)
    except (ValueError, OSError) as error:
        parser.error(str(error))
