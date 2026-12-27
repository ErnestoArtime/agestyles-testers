. $T/ir.sh
tel sube 4; tel tap "Añadir banner"; sleep 2; tel tap "Subir imagen"; sleep 5; curl -s "http://127.0.0.1:8787/_lab?fallo=503"; tel tap "Photo taken"; sleep 2; tel tap Done >/dev/null; sleep 6; tel foto w3; $T/u.sh 10; curl -s "http://127.0.0.1:8787/_lab?fallo=0"
tel atras; sleep 1; tel atras; sleep 1; tel ui | grep -q "Nuevo banner" && tel tap Cerrar; sleep 1
ir "Productos en revisión"; tel foto w5; $T/u.sh 25
tel tap "Vestido de lino"; sleep 4; tel foto w6; $T/u.sh 30
hoja h.jpg w3.jpg w5.jpg w6.jpg
