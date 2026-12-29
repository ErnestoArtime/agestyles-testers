. $T/h.sh
tel tap "Publicar ficha"; sleep 8; tel foto z1; tel ui | sed -n 5,9p; sq "select id,title,handle,status from product where title like 'Gorra c%'"
tel cierra negocio; tel abre negocio; tel tap Pedidos 1; sleep 4; tel tap "Ver Pedido #1"; sleep 4; tel baja 2; tel tap "Cancelar pedido" 1; sleep 3; tel foto a1; tel ui | tail -6; tel tap "cancelar" 0; sleep 5; tel foto a2; sq "select status from \"order\""
