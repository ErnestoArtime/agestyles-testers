. $T/h.sh
tel tap "Realizar pedido"; sleep 8; tel foto p3; tel ui | head -12
sq "select id,display_id,status from \"order\""
sq "select i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='AS-DS3DKRXC'"
prods; tel baja 3; tel tap "Pulover dos"; sleep 5; tel tap "Editar producto" 1; sleep 3; tel baja 2; tel ui | grep Retirar; tel tap "Retirar variante XL"; sleep 1; tel foto q1; tel tap "Guardar cambios"; sleep 8; tel foto q2; tel ui | sed -n 3,14p; tel baja 1; tel foto q3; tel ui | grep -A30 Variantes
sq "select title,deleted_at from product_variant where title in ('XL') order by created_at desc limit 2"
sq "select i.sku,i.deleted_at,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku='AS-DS3DKRXC'"
