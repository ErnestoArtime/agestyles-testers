tel tap "Talla de camiseta"; sleep 1; tel tap "Talla S"; tel tap "Talla M"; tel tap "Talla XXL"; tel foto a; tel ui | sed -n 18,50p
tel tap "Publicar ficha"; sleep 5; tel foto b; tel ui | sed -n 1,12p; tail -4 $T/puerta.log; tel sube 6; tel foto c; tel ui | head -10
hoja h.jpg a.jpg b.jpg c.jpg
