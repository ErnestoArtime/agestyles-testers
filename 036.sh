. $T/ir.sh
tel campo 0 "Oferta lab"; tel atras; tel tap "Oferta lab" >/dev/null; tel atras; tel baja 1; tel ui | grep "^\*" | tail -5; tel foto w3; tel tap "Añadir banner" 1 || tel tap "Guardar banner" || tel tap Guardar || tel tap Aceptar; sleep 2; tel sube 2; $T/u.sh 12; tel tap "Guardar portada"; sleep 4; tel foto w4; $T/u.sh 14; tail -2 $T/puerta.log | cut -c1-250
ir "Productos en revisión"; tel foto w5; $T/u.sh 25
tel tap "Vestido de lino"; sleep 4; tel foto w6; $T/u.sh 30
hoja h.jpg w3.jpg w4.jpg w5.jpg w6.jpg
