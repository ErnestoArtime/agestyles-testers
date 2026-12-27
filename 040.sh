tel tap "Borrar búsqueda"; tel baja 3; sleep 1; tel tap "Registrar alta de una unidad"; sleep 4; tel foto a
tel tap "Registrar otro movimiento" 1; sleep 1; tel ui | sed -n 5,60p;  tel foto b
F=$(tel ui | grep -c '^\*F'); echo campos $F
tel campo 0 "-5"; tel atras; tel tap "Registrar movimiento" || tel tap Registrar; sleep 2; tel foto c
hoja h.jpg a.jpg b.jpg c.jpg
