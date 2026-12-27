tel sube 1; tel tap "Análisis,"; sleep 4; tel foto a; tel ui | sed -n 2,12p; tail -2 $T/puerta.log | cut -c1-250
ir Inventario; tel foto b; tel ui | grep '^\*' | head; tel tap "Altavoz"; sleep 2; tel foto c; tel ui | grep '^\*' | head -20
ir Movimientos; tel foto d
entra.sh jugueteria-lectura; tel foto e; tel ui | grep '^\*'
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg
tel tap "Abrir menú"; tel sube 2;tel ui | grep '^\*'; tel atras
