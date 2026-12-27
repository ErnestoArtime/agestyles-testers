sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
tel tap "Ver Pedido"; sleep 4; tel foto 1; tel ui | head -45; tel atras; sleep 1
tel tap "Nuevo pedido manual"; sleep 4; tel foto 2; tel tap "Pantalón chino" ; sleep 1; tel foto 3; tel ui | grep -E "F |^\*" | head -30
for i in $(seq 6); do tel ui | grep -q "Confirmar pedido" && break; tel baja; done; tel tap "Confirmar pedido cobrado"; sleep 5; tel foto 4; tel ui | head -30
sql "select count(*) from information_schema.tables where table_name like '%agent_sale%'"; python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg; tel fallos
