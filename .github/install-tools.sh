#!/usr/bin/env bash
# Install pinned music tools: .github/install-tools.sh [lilypond] [musescore]
# The Ubuntu LilyPond 2.24.4 package fails with the system Ghostscript on 26.04,
# so keep lilypond-book and its EPS-to-PDF converter together in the official bundle.
set -euo pipefail

lilypond=2.24.4
lilypond_sha256=53bc1df875ee56dabe56ae1f0b4550237e0c9acc837b60f0ef8c42fc35a68641
musescore=4.7.8
musescore_build=4.7.8.261202124
musescore_sha256=afd44bd4917225b6ec6e7030ed2e9085250ac5f33e5ff617d7f9cdab7b4d5979

mkdir -p build/tools
cd build/tools

fetch() {  # URL SHA256 FILE
  curl --fail --location --silent --show-error --retry 3 --output "$3" "$1"
  echo "$2  $3" | sha256sum --check --strict -
}

for tool in "$@"; do
  case $tool in
    lilypond)
      fetch "https://gitlab.com/lilypond/lilypond/-/releases/v$lilypond/downloads/lilypond-$lilypond-linux-x86_64.tar.gz" \
        "$lilypond_sha256" lilypond.tar.gz
      tar -xzf lilypond.tar.gz
      bin=$PWD/lilypond-$lilypond/bin
      "$bin/lilypond" --version
      ;;
    musescore)
      fetch "https://github.com/musescore/MuseScore/releases/download/v$musescore/MuseScore-Studio-$musescore_build-x86_64.AppImage" \
        "$musescore_sha256" musescore.AppImage
      chmod +x musescore.AppImage
      ./musescore.AppImage --appimage-extract >/dev/null
      bin=$PWD/musescore-bin
      mkdir -p "$bin"
      printf '#!/bin/sh\nexec "%s/squashfs-root/AppRun" "$@"\n' "$PWD" > "$bin/mscore"
      chmod +x "$bin/mscore"
      MU_QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORM=offscreen "$bin/mscore" --version
      ;;
    *) echo "Unknown tool: $tool" >&2; exit 1 ;;
  esac
  echo "$bin" >> "$GITHUB_PATH"
done
