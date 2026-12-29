tel tap "Marcar como listo"; sleep 4; tel foto a; tel ui | tail -14; tel tap "Avisar que está listo"; sleep 4; tel foto b; tel ui | tail -14; tel tap "Confirmar entrega"; sleep 5; tel foto c; tel ui | tail -30; tel sube 4; tel foto d
hoja s.jpg a.jpg b.jpg c.jpg d.jpg
tel tap Cerrar; sleep 1; tel sube 9; tel foto e; tel ui | sed -n 5,30p
