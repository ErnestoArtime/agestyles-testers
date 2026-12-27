. $T/f.sh
tel tap "Demo · Bodega"; sleep 2; tel baja 6; c 3 "mal"; tel tap Guardar; sleep 3; tel sube 8; sleep 1; tel foto z1; tel ui | head -5; tel tap Cerrar; sleep 1; tel foto z2; u | sed -n 1,4p
tel tap "Demo · Belleza"; sleep 2; tel baja 6; tel foto z3; tel tap "Quitar plan"; sleep 1; tel foto z4; tel ui; tel tap "Quitar plan" 0; sleep 4; tel foto z5; u | grep -A5 "Belleza"
hoja h.jpg z1.jpg z2.jpg z3.jpg z4.jpg z5.jpg
