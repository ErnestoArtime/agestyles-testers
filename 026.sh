tel tap "Resumen" 0; sleep 5; tel ui | sed -n 14,20p
tel tap Pedidos 0; sleep 4; tel sube 5; tel tap "Nuevo pedido manual"; sleep 5; tel foto a; tel ui; tel campo 0 guayabera; adb shell input keyevent 111; sleep 2; tel tap "Añadir Guayabera" 0; sleep 2; tel foto b; tel ui; tel baja 2; tel foto c; tel ui | tail -30
hoja s.jpg a.jpg b.jpg c.jpg
