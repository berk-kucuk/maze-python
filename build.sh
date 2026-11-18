#!/usr/bin/env bash
# build.sh — build (and optionally install) the maze-python package.
#   ./build.sh            build  ->  ./maze-python-<ver>-<rel>-<arch>.pkg.tar.zst
#   ./build.sh --install  build, then install it with pacman
# Needs network once: makepkg downloads the pinned PyPI files and checks their sha256.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"
INSTALL=0
[ "${1:-}" = "--install" ] && INSTALL=1
echo ">> building maze-python with makepkg…"
makepkg -f --nodeps
PKGFILE=$(ls -t maze-python-*.pkg.tar.* 2>/dev/null | head -1 || true)
[ -n "$PKGFILE" ] || { echo "build.sh: no package produced" >&2; exit 1; }
rm -rf pkg src
echo ">> built: $PKGFILE"

# ── aarch64: the same sources, built in an Arch Linux ARM root ───────────────
#    (MazeLinux/tools/aarch64-build.sh). Skipped until that root is set up;
#    MAZE_NO_AARCH64=1 skips it on purpose. A failure here keeps the x86_64
#    package and is reported at the end.
AARCH64_TOOL="$PWD/../MazeLinux/tools/aarch64-build.sh"
AARCH64_FAILED=0
if [[ "${MAZE_NO_AARCH64:-0}" != 1 ]]; then
  if [[ -x "$AARCH64_TOOL" ]] && "$AARCH64_TOOL" ready; then
    "$AARCH64_TOOL" build "$PWD" "$PWD" || AARCH64_FAILED=1
  else
    echo "aarch64 skipped — set the ARM root up once: MazeLinux/tools/aarch64-build.sh setup"
  fi
fi
if [ "$INSTALL" -eq 1 ]; then
  sudo pacman -U --noconfirm "$PKGFILE"
fi
echo ">> done."

if [[ "$AARCH64_FAILED" == 1 ]]; then
  echo "the aarch64 build FAILED (x86_64 package above is fine) — see the log"
  exit 1
fi
