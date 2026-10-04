"""Project-local, headless MuseScore commands (no personal settings changed)."""
from pathlib import Path
import os
import shutil
import subprocess

from .musicxml import MusicError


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
    execute(["-o", str(destination), str(source.resolve())], directory)
    if not destination.is_file() or destination.stat().st_size == 0:
        raise MusicError("MuseScore reported success without creating a review score")
    return destination
