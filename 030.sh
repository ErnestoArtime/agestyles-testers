. $T/h.sh
en 300 1106 4 ""; tel ui | grep 'F '; pon "Sigue" 6000; tel sube 1; tel foto s3; tel ui | grep -E 'F |Guardar'
tel tap Guardar 0; sleep 5; tel foto s4; tel ui | grep -E 'F |Guardar|guardad'
