entra.sh moda-malecon | tail -1; tel espera Accesos 40; sleep 3; tel foto a; tel tap Productos; sleep 5; tel foto b; tel tap "Acciones del catálogo"; sleep 2; tel foto c; tel ui | tail -20; tel tap "Trae tu catálogo"; sleep 4; tel foto d; tel baja 1; tel foto e; tel atras; sleep 2; tel ui | grep "^\*" | head -30
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg; tel fallos
