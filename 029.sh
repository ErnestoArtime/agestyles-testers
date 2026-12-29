. $T/h.sh
tel tap "Fijar precios en CUP"; sleep 4; tel foto s2; tel ui
read x1 y1 <<<$(tel ui | grep 'F ' | sed -n 1p | sed -E 's/.*\[([0-9]+),([0-9]+) .*/\1 \2/'); read x2 y2 <<<$(tel ui | grep 'F ' | sed -n 2p | sed -E 's/.*\[([0-9]+),([0-9]+) .*/\1 \2/')
en $((x1+100)) $((y1+60)) 0 5000; en $((x2+100)) $((y2+60)) 0 6000; tel foto s3; tel ui | grep -E 'F |Guardar'
tel tap Guardar 0; sleep 4; tel foto s4; tel ui | grep -E 'F |Guardar|guardado'
