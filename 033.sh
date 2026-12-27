tel atras; sleep 1
cat > $T/ir.sh <<'E'
# ir.sh NOMBRE FOTO [bajadas]
tel tap "Abrir menú"; sleep 1; for k in 1 2 3 4; do if tel ui | grep -E "^\*.* $1 \[" | grep -q ',\([0-9]*\) '; then :; fi; tel ui | grep -qE "^\*\+? $1 \[" && break; tel baja 1; done
tel tap "$1" ${4:-0}; sleep 3; tel foto $2a; [ -n "$3" ] && { tel baja $3; tel foto $2b; }; true
E
chmod +x $T/ir.sh
for p in "Análisis:a" "Comisiones:b" "Agotados y avisos:c"; do bash $T/ir.sh "${p%%:*}" "${p##*:}" 1; done
hoja h1.jpg aa.jpg ab.jpg ba.jpg bb.jpg ca.jpg
