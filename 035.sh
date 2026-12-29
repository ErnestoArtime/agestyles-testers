. $T/h.sh
tel cierra negocio; tel abre negocio; sleep 2; tel tap "artículos agotados"; sleep 5; tel foto y1; tel ui | head -30
prods; tel tap "Compartir fotos con precio"; sleep 2; tel foto y2; tel tap "Guayabera"; tel ui | tail -16; tel foto y3
tel cierra negocio; tel abre negocio; tel tap Más; tel tap "Agotados y repo"; sleep 4; tel foto y4; tel ui | sed -n 5,30p
sq "select column_name from information_schema.columns where table_name='agestyles_inventory_movement'" | tr '\n' ' '
