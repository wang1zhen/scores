"""Project-local, headless MuseScore commands (no personal settings changed)."""
from pathlib import Path
import os
from zipfile import ZipFile
import xml.etree.ElementTree as ET
import shutil
import subprocess

from .musicxml import MusicError, load, strip_redundant_accidentals


def execute(arguments: list[str], directory: Path) -> str:
    directory = directory.resolve()
    directory.mkdir(parents=True, exist_ok=True)
    binary = shutil.which("mscore") or shutil.which("musescore")
    if not binary:
        raise MusicError("MuseScore is required for the final review-file import check")
    # Bypass the distro launcher, which runs xprop against the desktop.
    if Path("/usr/lib/musescore/mscore").exists():
        binary = "/usr/lib/musescore/mscore"
    env = os.environ.copy()
    for key, folder in [("XDG_CONFIG_HOME", "config"), ("XDG_CACHE_HOME", "cache"),
                        ("XDG_DATA_HOME", "data"), ("XDG_RUNTIME_DIR", "runtime"),
                        ("TMPDIR", "temp")]:
        path = directory / folder
        path.mkdir(exist_ok=True)
        if folder == "runtime":
            path.chmod(0o700)
        env[key] = str(path)
    # MuseScore 4.7 Linux overrides QT_QPA_PLATFORM unless MU_* is also set.
    env.update(MU_QT_QPA_PLATFORM="offscreen", QT_QPA_PLATFORM="offscreen")
    try:
        result = subprocess.run([binary, *arguments], env=env, capture_output=True, text=True, timeout=120)
    except subprocess.TimeoutExpired as error:
        raise MusicError("MuseScore import/export timed out after 120 seconds") from error
    output = result.stdout + result.stderr
    (directory / "command.log").write_text(output)
    if result.returncode:
        raise MusicError(f"MuseScore failed ({result.returncode}); see {directory / 'command.log'}")
    return output


def verify(source: Path, directory: Path) -> Path:
    destination = directory.resolve() / "musescore-check.mscz"
    root = load(source)
    directory.mkdir(parents=True, exist_ok=True)
    strip_redundant_accidentals(root)
    cleaned = directory.resolve() / "import-cleaned.musicxml"
    if source.resolve() == cleaned:
        raise MusicError("Use a separate directory for the MuseScore import check")
    ET.ElementTree(root).write(cleaned, encoding="utf-8", xml_declaration=True)
    execute(["-o", str(destination), str(cleaned)], directory)
    if not destination.is_file() or destination.stat().st_size == 0:
        raise MusicError("MuseScore reported success without creating a review score")
    if len(root.findall("part")) == 4:
        apply_quartet_preset(destination)
    return destination


def apply_quartet_preset(score: Path) -> None:
    """Use the repository's MuseSounds quartet mix for native review exports."""
    preset = Path(__file__).with_name("quartet.json").read_bytes()
    pending = score.with_suffix(".pending.mscz")
    with ZipFile(score) as src, ZipFile(pending, "w") as dst:
        for entry in src.infolist():
            if entry.filename != "audiosettings.json":
                dst.writestr(entry, src.read(entry))
        dst.writestr("audiosettings.json", preset)
    pending.replace(score)
