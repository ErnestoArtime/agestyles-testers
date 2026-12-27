tel tap "Pedido #18"; sleep 5; tel foto a; tel baja 2; tel tap "Iniciar preparación"; sleep 2; tel foto b; tel ui | grep -i "prepar\|cancel" ; tel tap "Iniciar preparación" 2 || tel tap "Iniciar preparación"; sleep 6; tel foto c
tel tap Cerrar; sleep 2; tel tap "Notificaciones, "; sleep 4; tel foto d; tel tap "Pedido nuevo"; sleep 6; tel foto e
hoja h.jpg a.jpg b.jpg c.jpg d.jpg e.jpg; tel fallos
