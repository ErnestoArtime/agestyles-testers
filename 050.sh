tel tap "Añadir secci"; sleep 1; tel campo 0 "Ofertas"; tel atras; tel tap "Champú de coco"; tel tap "Perfume floral"; busc "Aplicar"; tel tap Aplicar; sleep 1
busc "Añadir secci"; tel tap "Añadir secci"; sleep 1; tel campo 0 "Piel"; tel atras; busc "Crema hidra"; tel tap "Crema hidra"; busc Aplicar; tel tap Aplicar; sleep 1
tel ui | sed -n 5,30p; tel tap Bajar 0; sleep 1; tel tap "Guardar secc"; tel foto a; sleep 2; tail -1 $T/puerta.log
tel tap Eliminar 1; sleep 1; tel foto b; tel ui | tail -12; tel tap Cancelar; ti Belleza; bb; tel foto c; tel ui | grep '^\*' ; tel tap Ofertas; sleep 3; tel foto d
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
