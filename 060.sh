. $T/f.sh
tel xy 540 2250; tel atras; tel tap Inventario; sleep 5; pon 0 "camisa"; sleep 1; tel tap "Registrar alta de una unidad" 0; sleep 4; tel ui | grep -A2 "Camisa"; date
entra.sh jugueteria-lectura; sleep 3; tel foto a; tel ui | head -30; tel tap Más; sleep 2; tel foto b; tel tap "Agotados y avisos"; sleep 5; tel foto c; tel ui | grep -A5 "Muñeca"; tel tap "Mostrar Muñeca"; sleep 3; tel foto d; grep "POST.*restock" $T/puerta.log | tail -1
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
