sql() { docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
st() { sql "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku in ('DEMO-MODA-MALECON-VESTIDO-LINO-2','DEMO-MODA-MALECON-GUAYABERA-1')"; }
st; tel sube 4; tel tap "Vestido de lino verde · M"; sleep 1; tel foto 1
for i in $(seq 6); do tel ui | grep -q "Confirmar pedido" && break; tel baja; done; tel tap "Confirmar pedido cobrado"; sleep 5; tel foto 2; tel sube 4; tel foto 3; echo; st
tel atras; tel tap Inventario; sleep 5; tel foto 4; tel ui | grep "^\*" | head -14
python3 $T/hoja.py hoja.jpg 1.jpg 2.jpg 3.jpg 4.jpg; tel fallos; grep -aE " 5[0-9][0-9] " $T/puerta.log | tail -3
