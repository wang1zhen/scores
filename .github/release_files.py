"""Collect one job's PDFs under their release names, or --check that all are present."""
from pathlib import Path
import shutil
import sys

GALAMIAN = "books/galamian-scales-book/build/book/galamian-scales"
FILES = {
    "galamian": {
        "Galamian-Scales": GALAMIAN,
        **{f"Galamian-Scales-{i}": f"{GALAMIAN}-{i.lower()}" for i in ("Violin", "Viola", "Cello")},
    },
    "solo": {
        "Kreutzer-42-Etudes-Violin": "build/kreutzer/book/kreutzer-violin",
        "Kreutzer-42-Etudes-Viola": "build/kreutzer/book/kreutzer-viola",
        "Bach-Cello-Suites-Viola": "build/bach/book/viola",
        "Paganini-24-Caprices-Viola": "build/paganini/book/viola",
        "Vamos-Double-Stops-Violin": "build/vamos/book/violin",
        "Vamos-Double-Stops-Viola": "build/vamos/book/viola",
        "Trott-Melodious-Double-Stops-Violin": "build/trott/book/violin",
        "Trott-Melodious-Double-Stops-Viola": "build/trott/book/viola",
    },
    "arrangements": {
        "Moto-Perpetuo-Viola": "build/moto-perpetuo/moto-perpetuo",
        **{f"Yedie-{p}": f"build/yedie/yedie-{p.lower()}" for p in ("Score", "Violin", "Viola")},
        "Tooi-Sora-He-Score": "build/tooi-sora-he/duo/tooi-sora-he-violin-viola-piano",
        **{f"Tooi-Sora-He-{p}": f"build/tooi-sora-he/duo/tooi-sora-he-{p.lower()}" for p in ("Violin", "Viola")},
    },
}
RELEASE = Path("build/release")


def main(job):
    if job == "--check":
        names = {f"{name}.pdf" for files in FILES.values() for name in files}
        found = {p.name for p in RELEASE.glob("*.pdf")}
        if found != names:
            raise SystemExit(f"Missing: {sorted(names - found)}; unexpected: {sorted(found - names)}")
    else:
        RELEASE.mkdir(parents=True, exist_ok=True)
        for name, source in FILES[job].items():
            shutil.copyfile(f"{source}.pdf", RELEASE / f"{name}.pdf")
    for path in sorted(RELEASE.glob("*.pdf")):
        if path.read_bytes()[:5] != b"%PDF-":
            raise SystemExit(f"Not a PDF: {path}")
        print(path)


if __name__ == "__main__":
    main(sys.argv[1])
