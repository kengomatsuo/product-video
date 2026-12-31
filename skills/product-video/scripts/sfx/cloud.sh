#!/bin/bash
# Runs `sfx.py batch` off the Mac, so the sound models never load there (a batch grew to 9.5 GB and swapped every other
# session). From the film's folder:
#   bash ~/.claude/skills/product-video/scripts/sfx/cloud.sh moments.json picks [pc|cloud]
# pc (the default) hands itself to pc-run.ts, which takes the moments file as it lies here and waits for the PC's one
# heavy slot. cloud hands itself to cloud-run.ts, which runs the pushed commit, so the moments file is committed first;
# the session clones this public repo. Both install CPU torch and the CLAP and AST models once (about 1 GB, no account)
# and bring <out>/ back here. Captions (Qwen2-Audio, MLX) run only on Apple silicon, so a moment with "caption" fails.
set -euo pipefail
usage() { echo "usage: cloud.sh <moments.json> <out dir> [pc|cloud]" >&2; exit 2; }
[ $# -eq 2 ] || [ $# -eq 3 ] || usage
moments=$1; out=$2; where=${3:-pc}
case "$where" in pc|cloud) ;; *) usage ;; esac
if [ "$(uname)" = Darwin ]; then
  [ -f "$moments" ] || { echo "cloud.sh: no $moments here" >&2; exit 2; }
  if [ "$where" = pc ]; then
    # the cap counts the wait for the slot too
    exec bun "$HOME/.claude/scripts/pc-run.ts" --cap 120 --files "$out" -- \
      "bash ~/.claude/scripts/ci/slot.sh -- bash ~/.claude/skills/product-video/scripts/sfx/cloud.sh '$moments' '$out'"
  fi
  if [ -n "$(git status --porcelain -- "$moments")" ]; then
    echo "cloud.sh: $moments is not committed; the cloud runs the pushed commit. Commit it, then run this again." >&2; exit 3
  fi
  rel=$(git rev-parse --show-prefix); tmp=$(mktemp -d); code=0
  bun "$HOME/.claude/scripts/cloud-run.ts" --out "$tmp" --files "$out" -- \
    "git clone -q --depth 1 https://github.com/kengomatsuo/product-video /tmp/pv && bash /tmp/pv/skills/product-video/scripts/sfx/cloud.sh '$moments' '$out'" || code=$?
  if [ -d "$tmp/files/$rel$out" ]; then mkdir -p "$out" && cp -R "$tmp/files/$rel$out/." "$out/" && echo "cloud.sh: picks are in $out/"; fi
  exit $code
fi
here=$(cd "$(dirname "$0")" && pwd)
bash "$here/setup.sh"
"${SFX_HOME:-$HOME/.cache/audio-tools}/venv/bin/python" -I "$here/sfx.py" batch "$moments" --out "$out" --caption 0
