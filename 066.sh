grep -iE "invite|correo|email" $T/api.log | tail -5
entra.sh moda-malecon; ir "Equipo y permisos"; tel ui | sed -n 5,20p; tel tap "Gestor de pedidos"; sleep 1; tel foto a; tel ui | grep '^\*'; tel tap "Cambiar permisos"; sleep 1; tel foto b; tel tap "Solo lectura"; sleep 3; tel foto c; tail -2 $T/puerta.log | cut -c1-200; tel ui | sed -n 5,20p
hoja h.jpg a.jpg b.jpg c.jpg
