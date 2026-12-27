tel tap "Solo catálogo y pedidos" ; sleep 3; tail -1 $T/puerta.log; tel foto a
tel tap "Compartir enlace"; sleep 3; tel foto b; tel atras; sleep 1
ti Belleza; tel foto c; bb; tel foto d; tel tap "Crema"; tel ui | grep -iE "agregar|whats|pedir|carrito" | head
ir Resumen >/dev/null; hoja h.jpg a.jpg b.jpg c.jpg d.jpg
