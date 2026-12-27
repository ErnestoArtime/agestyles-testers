tel campo 0 " algodon-4" ; tel borra 0; tel atras; tel ui | sed -n 5,16p
tel tap "Borrar búsqueda"; tel campo 0 "ALGODON-4"; tel atras; sleep 1
tel tap "Registrar otro movimiento"; tel tap Ajuste; tel campo 1 "10"; tel atras; tel tap "Registrar movimiento"; sleep 1; tel foto a; tel ui | grep -i motivo
tel campo 2 "Conteo semanal"; tel atras; tel tap "Registrar movimiento"; sleep 3; tel foto b
tel tap "Registrar otro movimiento"; tel tap Venta; tel campo 1 "1"; tel atras; tel tap "Registrar movimiento"; sleep 4
tel tap "Registrar otro movimiento"; tel campo 1 "999999999999"; tel atras; tel tap "Registrar movimiento"; sleep 4; tel foto c; tail -1 $T/puerta.log
hoja h.jpg a.jpg b.jpg c.jpg
