curl -s "http://127.0.0.1:8787/_lab?ms=3000" >/dev/null; tel tap "Alimentos y bebidas"; sleep 1; tel foto a; curl -s "http://127.0.0.1:8787/_lab?ms=0" >/dev/null; sleep 7; tel foto b; tel atras; sleep 3
tel tap "Lápices de colores"; sleep 4; tel tap "Agregar al carrito" || tel tap Agregar; sleep 4; tel atras; sleep 1; tel tap Carrito; sleep 3; tel tap "Ir a pagar"; sleep 5; tel foto c; tel tap "Lo recojo"; sleep 2; tel foto d; tel ui
hoja h.jpg a.jpg b.jpg c.jpg d.jpg; tel fallos
