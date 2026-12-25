#!/usr/bin/env bash
# Descifra en esta máquina los informes que cada prueba deja, cifrados, en la rama resultados/<id>.
# Uso: bash agestyles/recoger.sh <id de la ejecución>
set -euo pipefail
RUN=$1; [[ "$RUN" =~ ^[0-9]+$ ]]; cd "$(dirname "$0")/.."
PRIV="$HOME/.mobile-agent-testers/ErnestoArtime_agestyles-testers.pem"; OUT="runs/$RUN"
rm -rf "$OUT"; mkdir -p "$OUT/enc"
git fetch -q origin "resultados/$RUN"
git archive FETCH_HEAD | tar x -C "$OUT/enc"
for key in $(find "$OUT/enc" -type f -name '*.key.bin'); do
  name=$(basename "$key" .key.bin); [[ "$name" =~ ^[A-Za-z0-9_-]+$ ]]
  tgz="$OUT/enc/$name.tgz"
  openssl pkeyutl -decrypt -inkey "$PRIV" -pkeyopt rsa_padding_mode:oaep -in "$key" |
    { read -r pass || true; printf '%s\n' "$pass"; } |
    openssl enc -d -aes-256-cbc -pbkdf2 -in "$(dirname "$key")/$name.tgz.enc" -pass stdin -out "$tgz"
  # Solo archivos y carpetas relativos: el contenido lo escribieron la app y los agentes.
  if tar tzf "$tgz" | grep -qE '(^|/)\.\.(/|$)|^/'; then echo "Ruta peligrosa en $name"; exit 1; fi
  if tar tvzf "$tgz" | grep -qvE '^[-d]'; then echo "Enlace en $name"; exit 1; fi
  mkdir -p "$OUT/$name"; tar xzf "$tgz" -C "$OUT/$name"; rm -f "$tgz"
done
rm -rf "$OUT/enc"
python3 scripts/summarize.py "$OUT" > "$OUT/SUMMARY.md" && echo "Resumen: $OUT/SUMMARY.md"
