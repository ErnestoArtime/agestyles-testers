q(){ docker exec pg psql -U agestyles_lab -d agestyles_mercur_lab -XAt -c "$1"; }
q "\d product_variant_inventory_item" | head -14
q "select v.title,v.sku,v.manage_inventory,l.inventory_item_id,l.required_quantity from product_variant v left join product_variant_inventory_item l on l.variant_id=v.id and l.deleted_at is null where v.product_id in ('prod_01MAV3Z7EPM8APH01EEB6VMAGA','prod_01MAV2FQR5H098V2YVS3GR1BKN')"
q "select fi.title,fi.sku,fi.quantity,fi.line_item_id,fi.inventory_item_id from fulfillment_item fi"
q "select id,title,variant_id,variant_sku from order_line_item"
q "select i.id,i.sku,l.stocked_quantity,l.reserved_quantity from inventory_item i join inventory_level l on l.inventory_item_id=i.id where i.sku ilike 'AS-%' or i.sku ilike '%VESTIDO%'"
