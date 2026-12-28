entra.sh moda-malecon | tail -1; sleep 2; tel tap Pedidos; sleep 4; tel ui | grep "Ver Pedido" | head; tel tap "Ver Pedido"; sleep 5; tel foto a; tel ui | grep "^\*"; tel tap "Registrar cobro"; sleep 2; tel foto b; tel tap "Registrar 1" || tel tap "Registrar"; sleep 6; tel foto c; tel baja 1; tel foto d
hoja h.jpg a.jpg b.jpg c.jpg d.jpg; tel fallos
