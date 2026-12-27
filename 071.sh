ir "Portada de mi tienda"; tel tap "Destacar Altavoz"; sleep 1; tel foto a; tel ui | sed -n 5,12p; tel tap "Guardar portada"; sleep 3; tel foto b; tail -1 $T/puerta.log | cut -c1-250
ir "Moneda y tasa"; tel tap 100; tel foto c; tel ui | grep -E '^\*\+|Guardar'
tel tap "Abrir menú"; tel tap "Más opciones" || { bb; tel tap "Más opciones"; }; sleep 2; for g in "Escaparate" "Configurar tienda" "Cuenta"; do tel tap "$g,"; done; tel foto d; tel ui | grep '^\*'; bb; tel ui | grep '^\*'
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
