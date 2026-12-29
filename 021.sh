tel tap Rechazar; sleep 1; tel foto a; tel ui | sed -n 6,24p; tel tap "La referencia no coincide"; sleep 1; tel tap "Rechazar pago"; sleep 4; tel foto b; tel ui | head -16
bash "$T/entra2.sh" moda-malecon; tel tap Notificaciones; sleep 3; tel ui | sed -n 5,10p; tel tap "Pago" ; sleep 5; tel foto c; tel ui | head -30; tel baja 3; tel foto d; tel ui | tail -28
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
