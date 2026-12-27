. $T/f.sh
tel sube 4; for p in "7 días" "90 días" "Este mes"; do tel tap "$p"; sleep 3; tel ui | grep -A6 "Ventas totales" | head -3; done
tel atras; tel tap "Agotados y avisos"; sleep 5; tel foto a; tel ui | sed -n 5,40p
tel xy 540 2250;tel atras; tel xy 540 2250; sleep 4; tel tap "Borrar búsqueda"; pon 0 "camisa"; sleep 1; tel ui | grep -A2 "Camisa"
tel tap "Registrar baja de una unidad" 0; sleep 4; tel ui | grep -A3 "Camisa"
