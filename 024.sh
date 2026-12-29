tel tap "Resumen" 1; sleep 5; tel foto a; tel ui | sed -n 5,30p
tel tap "Pedidos" 0; sleep 4; tel tap "Ver Pedido #20"; sleep 4;tel baja 4; tel tap "Cancelar pedido" 1; sleep 1; tel foto b; tel ui; tel tap "Cancelar pedido" 0; tel tap "Cancelar pedido" 1; sleep 5; tel foto c; tel ui | head -30
node "$T/p22.mjs" | grep -E "GUAYABERA-3|YAREY|BLUSA-ALGODON-2|PANTALON-CHINO-3"
