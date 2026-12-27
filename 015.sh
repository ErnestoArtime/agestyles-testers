. $T/f.sh
tel tap "Marcas"; sleep 2; u; tel foto m0; tel tap "Activar marcas"; sleep 4; tel foto m1; u
tel tap "Nueva marca"; sleep 1; tel tap "Añadir marca" || true; sleep 1; tel foto m2; u; c 0 "Lab Marca"; tel tap "Añadir marca"; sleep 4; u | tail -8
tel tap "Nueva marca"; sleep 1;  c 0 "LAB marca"; tel tap "Añadir marca"; sleep 2; tel foto m3; u
hoja h.jpg m0.jpg m1.jpg m2.jpg m3.jpg
