. $T/h.sh
tel tap "Editar producto" 1; sleep 3; tel baja 1; tel tap "Añadir variante"; sleep 4; tel foto h1; tel ui | tail -14
tel sube 1; tel baja 1; tel tap "Retirar variante"; sleep 1; tel foto h2; tel tap "Guardar cambios"; sleep 7; tel foto h3; tel ui; tel baja 1; tel foto h4; tel ui | tail -12
sq "select v.id,v.title,v.deleted_at from product_variant v join product p on p.id=v.product_id where p.title like 'Camiseta roja%'"
sq "select o.id,o.sku,o.deleted_at,o.variant_id from offer o join product_variant v on v.id=o.variant_id join product p on p.id=v.product_id where p.title like 'Camiseta roja%'" 
sq "select i.sku,i.deleted_at,l.stocked_quantity,l.deleted_at from inventory_item i left join inventory_level l on l.inventory_item_id=i.id where i.sku='AS-CCAN5ARX'"
