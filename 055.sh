. $T/f.sh
tel tap "Anular venta"; sleep 1; tel tap "Anular venta"; sleep 5; tel foto a; tel ui | sed -n 5,22p
tel tap "Exportar ventas"; sleep 4; tel foto b; tel ui | sed -n 1,3p; tel atras; sleep 1; tel atras; sleep 1; tel tap Análisis; sleep 5; tel foto c; tel ui; tel baja 2; tel foto d; tel ui | tail -40
hoja h.jpg a.jpg b.jpg c.jpg d.jpg
