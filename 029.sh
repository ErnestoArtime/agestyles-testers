tel tap "Anular venta"; sleep 2; tel foto a; tel ui | tail -8; tel tap "Anular venta" 0; tel tap "Anular venta" 1; sleep 5; tel foto b; tel ui | sed -n 5,16p
node "$T/p22.mjs" | grep GUAYABERA-1
tel tap Volver; sleep 2; tel tap "Análisis"; sleep 6; tel foto c; tel ui; tel baja 2; tel foto d; tel ui
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
