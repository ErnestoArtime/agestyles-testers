. $T/ir.sh
tel tap "Subir imagen"; sleep 6; $T/u.sh 14; tel foto w0; tel tap "Photo" || tel xy 180 1100; sleep 3; $T/u.sh 8; tel tap Done >/dev/null; sleep 6; tel foto w1; $T/u.sh 14
tel tap Listo >/dev/null || tel tap "Añadir" >/dev/null; sleep 5; tel foto w2; $T/u.sh 12
hoja h.jpg w0.jpg w1.jpg w2.jpg; tail -3 $T/puerta.log | cut -c1-250
