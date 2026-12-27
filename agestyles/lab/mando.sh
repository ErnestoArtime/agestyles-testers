#!/usr/bin/env bash
# Ejecuta en orden los pasos NNN.sh que el dueño del repo sube a la rama mando/<run> y publica la salida.
# Termina con el paso «fin», tras 25 min sin pasos o al agotar el tiempo del trabajo.
set -uo pipefail
R=$GITHUB_RUN_ID; O=$RUNNER_TEMP/salida; M=$RUNNER_TEMP/mando
export PATH="$PWD/agestyles/lab:$PATH" LAB="$PWD" T="$RUNNER_TEMP"
url=$(git config remote.origin.url)
auth=$(git config --get-regexp '^http\..*extraheader' | sed -n 1p | cut -d' ' -f2-)
mkdir -p "$O" "$M"; for d in "$O" "$M"; do git -C "$d" init -q; git -C "$d" remote add origin "$url"; git -C "$d" config http.https://github.com/.extraheader "$auth"; git -C "$d" config user.name lab; git -C "$d" config user.email lab@users.noreply.github.com; done
subir() { (cd "$O" && git checkout -q -B s && git add -A && git commit -qm "$1" && for i in 1 2 3; do git push -qf origin "s:refs/heads/salida/$R" && break; sleep 2; done); }
adb shell settings put global hide_error_dialogs 1; adb install -r buyer.apk; adb install -r business.apk
adb shell settings put system accelerometer_rotation 0; adb shell wm size > "$O/000.txt"; cat "$RUNNER_TEMP/cuentas.txt" >> "$O/000.txt"; subir 000
n=1; visto=$(date +%s)
while [ $(( $(date +%s) - visto )) -lt 1500 ]; do
  f=$(printf %03d $n)
  if git -C "$M" fetch -q --depth 1 origin "mando/$R" 2>/dev/null && git -C "$M" checkout -qf FETCH_HEAD && [ -f "$M/$f.sh" ]; then
    grep -qx fin "$M/$f.sh" && { echo fin > "$O/$f.txt"; subir "$f"; exit 0; }
    mkdir -p "$O/$f"; (cd "$O/$f" && timeout 420 bash "$M/$f.sh") > "$O/$f.txt" 2>&1; echo "[salida $?]" >> "$O/$f.txt"
    subir "$f"; n=$((n+1)); visto=$(date +%s)
  else sleep 2; fi
done
