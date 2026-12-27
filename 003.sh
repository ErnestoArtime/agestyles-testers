tel tap Continuar; sleep 8; tel foto 1; tel ui | head -40
tel tap Productos; sleep 5; tel foto 2; tel tap "Vestido de lino"; sleep 4; tel foto 3; tel ui; tel baja; tel foto 4
tel sube; tel tap "Editar producto"; sleep 4; tel foto 5; tel baja; tel foto 6; tel baja; tel foto 7; tel ui | tail -30; tel fallos
tail -40 $T/puerta.log | grep -v " 200 "
