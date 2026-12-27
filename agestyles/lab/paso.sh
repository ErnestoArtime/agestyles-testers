#!/usr/bin/env bash
# Desde el VPS: paso.sh <run>-<n> <N> < guion   → sube el paso, espera y deja la salida en runs/<run>/
set -euo pipefail
R=$1; f=$(printf %03d "$2"); cd "$(dirname "$0")/../.."; W=runs/lab-$R; mkdir -p "$W/m"
u=$(git config remote.origin.url); [ -d "$W/m/.git" ] || { git -C "$W/m" init -q; git -C "$W/m" remote add origin "$u"; git -C "$W/m" config user.name lab; git -C "$W/m" config user.email lab@users.noreply.github.com; }
cat > "$W/m/$f.sh"; git -C "$W/m" add -A; git -C "$W/m" commit -qm "$f"; git -C "$W/m" push -qf origin "HEAD:refs/heads/mando/$R" 2>/dev/null
for i in $(seq 260); do
  if git -C "$W/m" fetch -q --depth 1 origin "salida/$R" 2>/dev/null && git -C "$W/m" cat-file -e "FETCH_HEAD:$f.txt" 2>/dev/null; then
    git -C "$W/m" archive FETCH_HEAD | tar x -C "$W"; cat "$W/$f.txt"; ls "$W/$f" 2>/dev/null | tr '\n' ' '; exit 0; fi; sleep 2; done; echo "sin respuesta"; exit 1
