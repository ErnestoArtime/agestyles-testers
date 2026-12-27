tel abre negocio; tel xy 540 2250; sleep 5; tel campo 0 "ALGODON-4"; sleep 1; tel atras; sleep 1; tel ui | sed -n 5,18p
tel tap "Registrar otro movimiento"; sleep 1; tel tap Ajuste; tel campo 1 "10"; tel atras; tel tap "Registrar movimiento"; sleep 1; tel foto a
tel campo 2 "Conteo semanal"; tel atras; tel tap "Registrar movimiento"; sleep 4; tel foto b
tel tap "Registrar otro movimiento"; sleep 1; tel tap Venta; tel campo 1 "1"; tel atras; tel tap "Registrar movimiento"; sleep 5; tel foto d
tel tap "Registrar otro movimiento"; sleep 1; tel campo 1 "999999999999"; tel atras; tel tap "Registrar movimiento"; sleep 4; tel foto c; grep inventory-mov $T/puerta.log | tail -4
hoja h.jpg a.jpg b.jpg d.jpg c.jpg
