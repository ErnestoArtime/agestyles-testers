ir "Compartir mi tienda"; busc "Venta en la plat"; tel tap "Venta en la plat"; sleep 2; tail -1 $T/puerta.log
ir "Diseño de mi tienda"; tel foto a; tel ui | sed -n 5,20p; bb; tel foto b; tel ui; bb; tel ui
hoja h.jpg a.jpg b.jpg
